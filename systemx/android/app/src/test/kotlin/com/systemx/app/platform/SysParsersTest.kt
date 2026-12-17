package com.systemx.app.platform

import org.junit.Assert.assertEquals
import org.junit.Assert.assertNull
import org.junit.Assert.assertTrue
import org.junit.Test

class SysParsersTest {

    @Test
    fun getpropReadsKeysAndKeepsEmptyValues() {
        val props = SysParsers.getprop(
            sequenceOf(
                "[ro.product.marketname]: [Galaxy A54 5G]",
                "[ro.treble.enabled]: [true]",
                "[ro.empty]: []",
                "garbage line",
            ),
        )
        assertEquals("Galaxy A54 5G", props["ro.product.marketname"])
        assertEquals("true", props["ro.treble.enabled"])
        assertEquals("", props["ro.empty"])
        assertEquals(3, props.size)
    }

    @Test
    fun meminfoParsesKilobytes() {
        val mem = SysParsers.meminfo(
            listOf(
                "MemTotal:        7816000 kB",
                "MemAvailable:    2970000 kB",
                "SwapTotal:       8388604 kB",
                "HugePages_Total:       0",
                "Broken line",
            ),
        )
        assertEquals(7_816_000L, mem["MemTotal"])
        assertEquals(8_388_604L, mem["SwapTotal"])
        assertEquals(0L, mem["HugePages_Total"])
        assertNull(mem["Broken"])
    }

    @Test
    fun cpuinfoSplitsBlocksPerCore() {
        val text = """
            processor	: 0
            BogoMIPS	: 49.15
            CPU implementer	: 0x41
            CPU part	: 0xd46

            processor	: 8
            CPU implementer	: 0x41
            CPU part	: 0xd4e

            Hardware	: Qualcomm Technologies, Inc SM8650
        """.trimIndent()
        val blocks = SysParsers.cpuinfo(text)
        assertEquals(3, blocks.size)
        assertEquals("0", blocks[0]["processor"])
        assertEquals("0xd4e", blocks[1]["CPU part"])
        assertEquals("Qualcomm Technologies, Inc SM8650", blocks[2]["Hardware"])
    }

    @Test
    fun cpuPartNamesFromImplementerAndPart() {
        assertEquals("Cortex-A510", SysParsers.cpuPartName("0x41", "0xd46"))
        assertEquals("Cortex-X3", SysParsers.cpuPartName("0x41", "0xD4E"))
        assertEquals("Kryo Silver", SysParsers.cpuPartName("0x51", "0x805"))
        assertNull(SysParsers.cpuPartName("0x48", "0xd40"))
        assertNull(SysParsers.cpuPartName(null, "0xd46"))
        assertNull(SysParsers.cpuPartName("0x41", "not hex"))
    }

    @Test
    fun mountFsTypeFindsTheDataPartition() {
        val mounts = listOf(
            "/dev/block/dm-5 / ext4 ro,seclabel 0 0",
            "/dev/block/dm-48 /data f2fs rw,lazytime 0 0",
            "/dev/block/dm-48 /data/user/0 f2fs rw 0 0",
        )
        assertEquals("f2fs", SysParsers.mountFsType(mounts, "/data"))
        assertNull(SysParsers.mountFsType(mounts, "/vendor"))
    }

    @Test
    fun voltageAcceptsVoltsOrMillivolts() {
        assertEquals(4210, SysParsers.voltageMv(4210))
        assertEquals(4000, SysParsers.voltageMv(4))
        assertEquals(0, SysParsers.voltageMv(0))
    }

    @Test
    fun currentIsMilliampsAndPositiveWhileCharging() {
        // Microamps, correct sign.
        assertEquals(2140L, SysParsers.currentMa(2_140_000, charging = true))
        // Milliamps with the sign flipped by the maker.
        assertEquals(2140L, SysParsers.currentMa(-2140, charging = true))
        assertEquals(-450L, SysParsers.currentMa(450_000, charging = false))
        assertEquals(-450L, SysParsers.currentMa(-450, charging = false))
    }

    @Test
    fun chargeCounterAcceptsMicroOrMilliampHours() {
        assertEquals(3284L, SysParsers.chargeCounterMah(3_284_000))
        assertEquals(3284L, SysParsers.chargeCounterMah(3284))
    }

    @Test
    fun vulkanVersionUnpacks() {
        // VK_MAKE_VERSION(1, 3, 278)
        assertEquals("1.3.278", SysParsers.vulkanVersion((1 shl 22) or (3 shl 12) or 278))
        assertNull(SysParsers.vulkanVersion(0))
        assertTrue(SysParsers.vulkanVersion(1 shl 22)!!.startsWith("1.0"))
    }

    @Test
    fun setupTimeNeedsThreeAppsWithinADay() {
        val day = 86_400_000L
        val odd = 1_500_000_000_000L
        val setup = 1_700_000_000_000L
        assertEquals(setup, SysParsers.setupTime(listOf(odd, setup, setup + 1000, setup + 2000, setup + 30 * day)))
        assertNull(SysParsers.setupTime(listOf(odd, setup)))
    }

    @Test
    fun setupTimeIgnoresPlaceholdersBeforeTheFactoryDate() {
        // Galaxy S21 Ultra (SM-G998U): built-in apps stamped ~1 Jan 2020,
        // phone made 28 Oct 2021, real set-up later.
        val placeholder = 1_577_836_800_000L // 2020-01-01T00:00Z
        val made = SysParsers.dayStartMs("2021-10-28")!!
        val setup = 1_640_000_000_000L // Dec 2021
        val times = listOf(placeholder, placeholder, placeholder, setup, setup + 1000, setup + 2000)
        assertEquals(placeholder, SysParsers.setupTime(times))
        assertEquals(setup, SysParsers.setupTime(times, made))
        assertNull(SysParsers.setupTime(listOf(placeholder, placeholder, placeholder), made))
        assertNull(SysParsers.setupTime(listOf(1_200_000_000_000L, 1_200_000_000_000L, 1_200_000_000_000L)))
        assertNull(SysParsers.dayStartMs("not a date"))
        assertNull(SysParsers.dayStartMs(null))
    }

    @Test
    fun skinThermalZonesFindBodySensorsOnly() {
        val zones = SysParsers.skinThermalZones(
            mapOf(
                0 to "cpu-0-0-usr",
                1 to "skin-therm",
                2 to "VIRTUAL-SKIN",
                3 to "battery",
                4 to "shell_frontal",
                5 to "skin-msm-cpu",
            ),
        )
        assertEquals(listOf(1, 2, 4), zones)
    }

    @Test
    fun cpuThermalZonesSkipGpuBatteryAndSkin() {
        val zones = SysParsers.cpuThermalZones(
            mapOf(
                0 to "aoss0-usr",
                1 to "cpu-0-0-usr",
                2 to "cpu-1-3-usr",
                3 to "gpuss-0-usr",
                4 to "battery",
                5 to "mtktscpu",
                6 to "skin-therm",
                7 to "cpuss-0-usr",
                8 to "BIG",
            ),
        )
        assertEquals(listOf(1, 2, 5, 7, 8), zones)
    }

    @Test
    fun thermalReadingsAcceptMillidegreesOrDegrees() {
        assertEquals(41.5, SysParsers.thermalC(41_500)!!, 0.001)
        assertEquals(38.0, SysParsers.thermalC(38)!!, 0.001)
        assertNull(SysParsers.thermalC(0))
        assertNull(SysParsers.thermalC(-40_000))
        assertNull(SysParsers.thermalC(255_000))
    }

    @Test
    fun oneUiVersionReadsSamsungsNumber() {
        assertEquals("8.0", SysParsers.oneUiVersion("80000"))
        assertEquals("6.1", SysParsers.oneUiVersion("60100"))
        assertEquals("5.1.1", SysParsers.oneUiVersion("50101"))
        assertNull(SysParsers.oneUiVersion(null))
        assertNull(SysParsers.oneUiVersion("abc"))
        assertNull(SysParsers.oneUiVersion("8"))
    }

    @Test
    fun cycleCountTreatsZeroAsUnknown() {
        assertNull(SysParsers.cycleCount(0))
        assertNull(SysParsers.cycleCount(-1))
        assertNull(SysParsers.cycleCount(null))
        assertEquals(312L, SysParsers.cycleCount(312))
    }

    @Test
    fun samsungModelNumbersBecomeRetailNames() {
        assertEquals("Galaxy S24 Ultra", SysParsers.samsungMarketName("SM-S928N"))
        assertEquals("Galaxy S24 Ultra", SysParsers.samsungMarketName("SM-S928B"))
        assertEquals("Galaxy A54 5G", SysParsers.samsungMarketName("SM-A546E"))
        assertEquals("Galaxy Z Fold6", SysParsers.samsungMarketName("SM-F956U1"))
        assertNull(SysParsers.samsungMarketName("SM-Z999X"))
        assertNull(SysParsers.samsungMarketName("Pixel 8"))
    }

    @Test
    fun chargeCounterUnitFollowsTheLevel() {
        // 5000 mAh battery at 1% reports 50000 µAh.
        assertEquals(50L, SysParsers.chargeCounterMah(50_000, level = 1))
        assertEquals(3284L, SysParsers.chargeCounterMah(3_284_000, level = 72))
        assertEquals(3284L, SysParsers.chargeCounterMah(3284, level = 72))
    }

    @Test
    fun sessionCapacityNeedsEnoughChargeAndSaneNumbers() {
        // 2300 mAh for 50% -> 4600 mAh.
        assertEquals(4600L, SysParsers.sessionCapacityMah(1000, 3300, 20, 70))
        assertNull(SysParsers.sessionCapacityMah(1000, 1400, 20, 30)) // only 10%
        assertNull(SysParsers.sessionCapacityMah(null, 3300, 20, 70))
        assertNull(SysParsers.sessionCapacityMah(3300, 1000, 20, 70)) // went down
        assertNull(SysParsers.sessionCapacityMah(1000, 1100, 20, 70)) // 200 mAh: implausible
    }

    @Test
    fun factoryDateAcceptsSamsungFormats() {
        assertEquals("2024-01-13", SysParsers.factoryDate("2024.01.13"))
        assertEquals("2024-01-13", SysParsers.factoryDate("20240113"))
        assertEquals("2024-01-13", SysParsers.factoryDate(" 2024-01-13 "))
        assertEquals(null, SysParsers.factoryDate("unknown"))
        assertEquals(null, SysParsers.factoryDate("2024.13.40"))
        assertEquals(null, SysParsers.factoryDate(null))
    }

    @Test
    fun packageDisplayNameUsesTheLastMeaningfulPart() {
        assertEquals("Photopicker", SysParsers.packageDisplayName("com.google.android.photopicker"))
        assertEquals("Whatsapp", SysParsers.packageDisplayName("com.whatsapp"))
        assertEquals("Facebook", SysParsers.packageDisplayName("com.facebook.android"))
        assertEquals("Snap", SysParsers.packageDisplayName("com.snap"))
    }
}
