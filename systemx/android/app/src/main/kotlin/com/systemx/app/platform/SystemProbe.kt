package com.systemx.app.platform

import android.Manifest
import android.app.KeyguardManager
import android.app.admin.DevicePolicyManager
import android.content.Context
import android.content.pm.PackageManager
import android.hardware.biometrics.BiometricManager
import android.os.Build
import android.os.SystemClock
import android.provider.Settings
import android.telephony.TelephonyManager
import java.io.File
import java.util.Locale
import java.util.TimeZone

/** Device identity, OS details and the security checklist. */
internal class SystemProbe(private val ctx: Context) {

    fun identity(): DeviceIdentity {
        val made = SysParsers.factoryDate(Sys.firstProp("ril.rfcal_date", "ro.vendor.rfcal_date"))
        // Samsung first: some of its builds fill these properties with codes.
        val market = samsungName() ?: Sys.firstProp(
            "ro.product.marketname",
            "ro.product.vendor.marketname",
            "ro.product.odm.marketname",
            "ro.config.marketing_name",
            "ro.vendor.product.display",
        ) ?: Build.MODEL

        val countryIso = Sys.firstProp(
            "ro.csc.countryiso_code",
            "ro.miui.region",
            "persist.sys.oplus.region",
            "ro.product.country.region",
        )?.uppercase(Locale.ROOT)?.takeIf { it.length == 2 && it.all(Char::isLetter) }

        return DeviceIdentity(
            manufacturer = Build.MANUFACTURER.replaceFirstChar { it.titlecase(Locale.ROOT) },
            brand = Build.BRAND.replaceFirstChar { it.titlecase(Locale.ROOT) },
            model = Build.MODEL,
            marketName = market,
            codename = Build.DEVICE,
            product = Build.PRODUCT,
            board = Build.BOARD,
            hardware = Build.HARDWARE,
            isTablet = ctx.resources.configuration.smallestScreenWidthDp >= 600,
            deviceName = Sys.safe { Settings.Global.getString(ctx.contentResolver, Settings.Global.DEVICE_NAME) }
                ?.ifBlank { null },
            androidId = Sys.safe { Settings.Secure.getString(ctx.contentResolver, Settings.Secure.ANDROID_ID) }
                ?.ifBlank { null },
            salesCode = Sys.firstProp("ro.csc.sales_code", "persist.omc.sales_code", "ro.boot.sales_code", "ro.carrier")
                ?.takeUnless { it.equals("unknown", ignoreCase = true) },
            salesCountryIso = countryIso,
            salesCountry = countryIso?.let { Sys.safe { Locale.Builder().setRegion(it).build().displayCountry } }
                ?.ifBlank { null },
            salesRegion = Sys.firstProp("ro.csc.country_code", "ro.boot.hwc", "ro.boot.hwcountry")
                ?.takeUnless { it.equals("unknown", ignoreCase = true) },
            productLocale = Sys.prop("ro.product.locale"),
            firstApiLevel = Sys.firstProp("ro.product.first_api_level", "ro.board.first_api_level")
                ?.toLongOrNull()?.takeIf { it > 0 },
            hardwareRevision = Sys.firstProp("ro.revision", "ro.boot.revision", "ro.boot.hw_rev", "ro.boot.hardware.revision"),
            oemSkin = oemSkin(),
            warrantyVoid = Sys.prop("ro.boot.warranty_bit")?.let { if (it == "0") false else if (it == "1") true else null },
            manufacturedDate = made,
            setupTimeMs = setupTimeMs(made),
            productCode = Sys.firstProp("ril.product_code", "ro.product.product_code")
                ?.takeUnless { it.equals("unknown", ignoreCase = true) },
            phoneType = Sys.safe {
                when (ctx.getSystemService(TelephonyManager::class.java)?.phoneType) {
                    TelephonyManager.PHONE_TYPE_GSM -> "gsm"
                    TelephonyManager.PHONE_TYPE_CDMA -> "cdma"
                    TelephonyManager.PHONE_TYPE_SIP -> "sip"
                    TelephonyManager.PHONE_TYPE_NONE -> "none"
                    else -> null
                }
            },
            esimSupported = Sys.safe { ctx.packageManager.hasSystemFeature("android.hardware.telephony.euicc") },
        )
    }

    /** The maker's Android skin, read from the property each one sets. */
    private fun oemSkin(): String? {
        SysParsers.oneUiVersion(Sys.prop("ro.build.version.oneui"))?.let { return "One UI $it" }
        Sys.prop("ro.mi.os.version.name")?.let { return "HyperOS " + it.removePrefix("OS") }
        Sys.prop("ro.miui.ui.version.name")?.let { return "MIUI " + it.removePrefix("V") }
        Sys.prop("ro.build.version.oplusrom")?.let { v ->
            val name = when (Build.BRAND.lowercase(Locale.ROOT)) {
                "oneplus" -> "OxygenOS"
                "realme" -> "realme UI"
                else -> "ColorOS"
            }
            return "$name " + v.removePrefix("V")
        }
        Sys.prop("ro.vivo.os.build.display.id")?.let { return it }
        Sys.prop("ro.build.version.emui")?.let { return it.replace("EmotionUI_", "EMUI ") }
        return null
    }

    /**
     * Samsung has no marketing-name property: look the model number up, then
     * fall back to the device name, which is the retail name ("Galaxy A54
     * 5G") unless the user renamed the phone.
     */
    private fun samsungName(): String? {
        if (!Build.MANUFACTURER.equals("samsung", ignoreCase = true)) return null
        SysParsers.samsungMarketName(Build.MODEL)?.let { return it }
        return Sys.safe { Settings.Global.getString(ctx.contentResolver, Settings.Global.DEVICE_NAME) }
            ?.takeIf { it.startsWith("Galaxy", ignoreCase = true) }
    }

    /**
     * Roughly when the phone was set up since its last factory reset: Android
     * records each app's first install time, and the built-in apps get theirs
     * on the first boot after a reset. Some phones stamp built-in apps with a
     * placeholder date (2009) instead, so those are ignored, and three apps
     * must agree within a day so one odd timestamp can't decide it. Other
     * firmware uses a later placeholder (around 1 Jan 2020), so nothing
     * before the phone's factory date ([made], when known) counts either.
     */
    private fun setupTimeMs(made: String?): Long? = Sys.safe {
        val now = System.currentTimeMillis()
        val times = ctx.packageManager.getInstalledPackages(0)
            .map { it.firstInstallTime }
            .filter { it <= now }
            .sorted()
        SysParsers.setupTime(times, SysParsers.dayStartMs(made))
    }

    fun system(): SystemInfo {
        val pm = ctx.packageManager
        fun pkgVersion(name: String) = Sys.safe { pm.getPackageInfo(name, 0).versionName }

        return SystemInfo(
            release = Build.VERSION.RELEASE,
            sdk = Build.VERSION.SDK_INT.toLong(),
            securityPatch = Build.VERSION.SECURITY_PATCH.ifBlank { null },
            buildId = Build.ID,
            buildDisplay = Build.DISPLAY,
            fingerprint = Build.FINGERPRINT,
            incremental = Build.VERSION.INCREMENTAL,
            buildType = Build.TYPE,
            tags = Build.TAGS ?: "",
            buildTimeMs = Build.TIME,
            bootloader = Build.BOOTLOADER,
            baseband = Sys.safe { Build.getRadioVersion() }?.ifBlank { null },
            kernel = System.getProperty("os.version") ?: Sys.read("/proc/version") ?: "",
            vm = listOfNotNull(System.getProperty("java.vm.name"), System.getProperty("java.vm.version"))
                .joinToString(" "),
            uptimeMs = SystemClock.elapsedRealtime(),
            locale = Locale.getDefault().toLanguageTag(),
            timezone = TimeZone.getDefault().id,
            playServices = pkgVersion("com.google.android.gms"),
            playStore = pkgVersion("com.android.vending"),
            playSystemUpdate = pkgVersion("com.google.android.modulemetadata"),
            treble = Sys.prop("ro.treble.enabled")?.let { it == "true" },
            seamlessUpdates = Sys.prop("ro.build.ab_update")?.let { it == "true" } ?: false,
            dynamicPartitions = Sys.prop("ro.boot.dynamic_partitions")?.let { it == "true" } ?: false,
            rootDetected = rootDetected(),
            encryption = encryption(),
        )
    }

    fun security(): SecurityInfo {
        val km = ctx.getSystemService(KeyguardManager::class.java)
        val cr = ctx.contentResolver
        val lockedProp = Sys.prop("ro.boot.flash.locked")
        val vbmetaState = Sys.prop("ro.boot.vbmeta.device_state")
        return SecurityInfo(
            screenLock = km?.isDeviceSecure ?: false,
            encryption = encryption(),
            securityPatch = Build.VERSION.SECURITY_PATCH.ifBlank { null },
            devOptions = Sys.safe {
                Settings.Global.getInt(cr, Settings.Global.DEVELOPMENT_SETTINGS_ENABLED, 0) == 1
            } ?: false,
            adb = Sys.safe { Settings.Global.getInt(cr, Settings.Global.ADB_ENABLED, 0) == 1 } ?: false,
            verifiedBoot = Sys.prop("ro.boot.verifiedbootstate"),
            bootloaderLocked = when {
                lockedProp != null -> lockedProp == "1"
                vbmetaState != null -> vbmetaState == "locked"
                else -> null
            },
            rootDetected = rootDetected(),
            biometricStatus = biometricStatus(),
        )
    }

    private fun encryption(): String {
        val dpm = ctx.getSystemService(DevicePolicyManager::class.java) ?: return "unknown"
        return when (Sys.safe { dpm.storageEncryptionStatus }) {
            DevicePolicyManager.ENCRYPTION_STATUS_ACTIVE,
            DevicePolicyManager.ENCRYPTION_STATUS_ACTIVE_PER_USER,
            DevicePolicyManager.ENCRYPTION_STATUS_ACTIVE_DEFAULT_KEY -> "encrypted"
            DevicePolicyManager.ENCRYPTION_STATUS_INACTIVE -> "unencrypted"
            else -> "unknown"
        }
    }

    /** Informational only: looks for common su binaries and test-keys builds. */
    private fun rootDetected(): Boolean {
        val paths = listOf(
            "/system/bin/su", "/system/xbin/su", "/sbin/su", "/system/sbin/su",
            "/vendor/bin/su", "/su/bin/su", "/data/adb/magisk", "/system/app/Superuser.apk",
        )
        return paths.any { Sys.safe { File(it).exists() } == true } ||
            (Build.TAGS?.contains("test-keys") == true)
    }

    private fun biometricStatus(): String {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.Q) return "unavailable"
        if (ctx.checkSelfPermission(Manifest.permission.USE_BIOMETRIC) != PackageManager.PERMISSION_GRANTED) {
            return "unavailable"
        }
        val bm = ctx.getSystemService(BiometricManager::class.java) ?: return "unavailable"
        val result = Sys.safe {
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
                bm.canAuthenticate(BiometricManager.Authenticators.BIOMETRIC_WEAK)
            } else {
                @Suppress("DEPRECATION") bm.canAuthenticate()
            }
        } ?: return "unavailable"
        return when (result) {
            BiometricManager.BIOMETRIC_SUCCESS -> "enrolled"
            BiometricManager.BIOMETRIC_ERROR_NONE_ENROLLED -> "none_enrolled"
            BiometricManager.BIOMETRIC_ERROR_NO_HARDWARE -> "no_hardware"
            else -> "unavailable"
        }
    }
}
