import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_bn.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('bn'),
    Locale('en'),
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'SystemX'**
  String get appName;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navDevice.
  ///
  /// In en, this message translates to:
  /// **'Device'**
  String get navDevice;

  /// No description provided for @navTests.
  ///
  /// In en, this message translates to:
  /// **'Tests'**
  String get navTests;

  /// No description provided for @navMonitor.
  ///
  /// In en, this message translates to:
  /// **'Monitor'**
  String get navMonitor;

  /// No description provided for @onb1Title.
  ///
  /// In en, this message translates to:
  /// **'Know your phone, inside out'**
  String get onb1Title;

  /// No description provided for @onb1Body.
  ///
  /// In en, this message translates to:
  /// **'Live stats and every spec your phone exposes, in one clear place.'**
  String get onb1Body;

  /// No description provided for @onb2Title.
  ///
  /// In en, this message translates to:
  /// **'Test every part'**
  String get onb2Title;

  /// No description provided for @onb2Body.
  ///
  /// In en, this message translates to:
  /// **'A guided checkup tests the screen, speakers, cameras, sensors and more, then gives you a report.'**
  String get onb2Body;

  /// No description provided for @onb3Title.
  ///
  /// In en, this message translates to:
  /// **'Private by design'**
  String get onb3Title;

  /// No description provided for @onb3Body.
  ///
  /// In en, this message translates to:
  /// **'No account, no tracking. Your data never leaves this phone.'**
  String get onb3Body;

  /// No description provided for @onbSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get onbSkip;

  /// No description provided for @onbNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get onbNext;

  /// No description provided for @onbStart.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get onbStart;

  /// No description provided for @greetingMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get greetingMorning;

  /// No description provided for @greetingAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon'**
  String get greetingAfternoon;

  /// No description provided for @greetingEvening.
  ///
  /// In en, this message translates to:
  /// **'Good evening'**
  String get greetingEvening;

  /// No description provided for @homeYourPhone.
  ///
  /// In en, this message translates to:
  /// **'Your phone'**
  String get homeYourPhone;

  /// No description provided for @healthExcellent.
  ///
  /// In en, this message translates to:
  /// **'Excellent health'**
  String get healthExcellent;

  /// No description provided for @healthScoreLabel.
  ///
  /// In en, this message translates to:
  /// **'Score'**
  String get healthScoreLabel;

  /// No description provided for @runCheckup.
  ///
  /// In en, this message translates to:
  /// **'Run checkup'**
  String get runCheckup;

  /// No description provided for @metricCpu.
  ///
  /// In en, this message translates to:
  /// **'CPU'**
  String get metricCpu;

  /// No description provided for @metricMemory.
  ///
  /// In en, this message translates to:
  /// **'Memory'**
  String get metricMemory;

  /// No description provided for @metricBattery.
  ///
  /// In en, this message translates to:
  /// **'Battery'**
  String get metricBattery;

  /// No description provided for @metricStorage.
  ///
  /// In en, this message translates to:
  /// **'Storage'**
  String get metricStorage;

  /// No description provided for @metricNetwork.
  ///
  /// In en, this message translates to:
  /// **'Network'**
  String get metricNetwork;

  /// No description provided for @metricThermal.
  ///
  /// In en, this message translates to:
  /// **'Thermal'**
  String get metricThermal;

  /// No description provided for @freeAmount.
  ///
  /// In en, this message translates to:
  /// **'{amount} free'**
  String freeAmount(String amount);

  /// No description provided for @thermalNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get thermalNormal;

  /// No description provided for @headroom.
  ///
  /// In en, this message translates to:
  /// **'Headroom {percent}%'**
  String headroom(int percent);

  /// No description provided for @tipChargeLimit.
  ///
  /// In en, this message translates to:
  /// **'Unplug at 80% to slow battery wear.'**
  String get tipChargeLimit;

  /// No description provided for @tipSetAlarm.
  ///
  /// In en, this message translates to:
  /// **'Set alarm'**
  String get tipSetAlarm;

  /// No description provided for @sample.
  ///
  /// In en, this message translates to:
  /// **'Sample'**
  String get sample;

  /// No description provided for @deviceTitle.
  ///
  /// In en, this message translates to:
  /// **'Device'**
  String get deviceTitle;

  /// No description provided for @deviceSearch.
  ///
  /// In en, this message translates to:
  /// **'Search specs'**
  String get deviceSearch;

  /// No description provided for @deviceHeroTitle.
  ///
  /// In en, this message translates to:
  /// **'This phone'**
  String get deviceHeroTitle;

  /// No description provided for @catDevice.
  ///
  /// In en, this message translates to:
  /// **'Device'**
  String get catDevice;

  /// No description provided for @catDeviceSub.
  ///
  /// In en, this message translates to:
  /// **'Model, maker, codename'**
  String get catDeviceSub;

  /// No description provided for @catSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get catSystem;

  /// No description provided for @catSystemSub.
  ///
  /// In en, this message translates to:
  /// **'Android version, security patch, kernel'**
  String get catSystemSub;

  /// No description provided for @catProcessor.
  ///
  /// In en, this message translates to:
  /// **'Processor'**
  String get catProcessor;

  /// No description provided for @catProcessorSub.
  ///
  /// In en, this message translates to:
  /// **'Chip, cores, live clock speeds'**
  String get catProcessorSub;

  /// No description provided for @catGpu.
  ///
  /// In en, this message translates to:
  /// **'Graphics'**
  String get catGpu;

  /// No description provided for @catGpuSub.
  ///
  /// In en, this message translates to:
  /// **'GPU, OpenGL ES, Vulkan'**
  String get catGpuSub;

  /// No description provided for @catMemory.
  ///
  /// In en, this message translates to:
  /// **'Memory'**
  String get catMemory;

  /// No description provided for @catMemorySub.
  ///
  /// In en, this message translates to:
  /// **'RAM in use and available'**
  String get catMemorySub;

  /// No description provided for @catStorage.
  ///
  /// In en, this message translates to:
  /// **'Storage'**
  String get catStorage;

  /// No description provided for @catStorageSub.
  ///
  /// In en, this message translates to:
  /// **'Internal space, SD card, USB'**
  String get catStorageSub;

  /// No description provided for @catBattery.
  ///
  /// In en, this message translates to:
  /// **'Battery'**
  String get catBattery;

  /// No description provided for @catBatterySub.
  ///
  /// In en, this message translates to:
  /// **'Health, temperature, charging speed'**
  String get catBatterySub;

  /// No description provided for @catDisplay.
  ///
  /// In en, this message translates to:
  /// **'Display'**
  String get catDisplay;

  /// No description provided for @catDisplaySub.
  ///
  /// In en, this message translates to:
  /// **'Resolution, refresh rate, HDR'**
  String get catDisplaySub;

  /// No description provided for @catNetwork.
  ///
  /// In en, this message translates to:
  /// **'Network'**
  String get catNetwork;

  /// No description provided for @catNetworkSub.
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi, mobile data, IP addresses'**
  String get catNetworkSub;

  /// No description provided for @catSim.
  ///
  /// In en, this message translates to:
  /// **'SIM & mobile'**
  String get catSim;

  /// No description provided for @catSimSub.
  ///
  /// In en, this message translates to:
  /// **'Carrier, signal, balance check'**
  String get catSimSub;

  /// No description provided for @catCameras.
  ///
  /// In en, this message translates to:
  /// **'Cameras'**
  String get catCameras;

  /// No description provided for @catCamerasSub.
  ///
  /// In en, this message translates to:
  /// **'Megapixels, aperture, video'**
  String get catCamerasSub;

  /// No description provided for @catSensors.
  ///
  /// In en, this message translates to:
  /// **'Sensors'**
  String get catSensors;

  /// No description provided for @catSensorsSub.
  ///
  /// In en, this message translates to:
  /// **'Every sensor with live readings'**
  String get catSensorsSub;

  /// No description provided for @catMedia.
  ///
  /// In en, this message translates to:
  /// **'Media'**
  String get catMedia;

  /// No description provided for @catMediaSub.
  ///
  /// In en, this message translates to:
  /// **'Codecs, DRM, audio outputs'**
  String get catMediaSub;

  /// No description provided for @catFeatures.
  ///
  /// In en, this message translates to:
  /// **'Features'**
  String get catFeatures;

  /// No description provided for @catFeaturesSub.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth, NFC, 5G, fingerprint'**
  String get catFeaturesSub;

  /// No description provided for @catSecurity.
  ///
  /// In en, this message translates to:
  /// **'Security check'**
  String get catSecurity;

  /// No description provided for @catSecuritySub.
  ///
  /// In en, this message translates to:
  /// **'Screen lock, encryption, updates'**
  String get catSecuritySub;

  /// No description provided for @testsTitle.
  ///
  /// In en, this message translates to:
  /// **'Tests'**
  String get testsTitle;

  /// No description provided for @checkupTitle.
  ///
  /// In en, this message translates to:
  /// **'Full checkup'**
  String get checkupTitle;

  /// No description provided for @checkupMeta.
  ///
  /// In en, this message translates to:
  /// **'{count} tests, about {minutes} minutes'**
  String checkupMeta(int count, int minutes);

  /// No description provided for @checkupBody.
  ///
  /// In en, this message translates to:
  /// **'Automatic tests run on their own. We\'ll ask you about the rest.'**
  String get checkupBody;

  /// No description provided for @startCheckup.
  ///
  /// In en, this message translates to:
  /// **'Start checkup'**
  String get startCheckup;

  /// No description provided for @singleTests.
  ///
  /// In en, this message translates to:
  /// **'Single tests'**
  String get singleTests;

  /// No description provided for @testDisplay.
  ///
  /// In en, this message translates to:
  /// **'Display'**
  String get testDisplay;

  /// No description provided for @testTouch.
  ///
  /// In en, this message translates to:
  /// **'Touch'**
  String get testTouch;

  /// No description provided for @testSpeaker.
  ///
  /// In en, this message translates to:
  /// **'Speaker'**
  String get testSpeaker;

  /// No description provided for @testEarpiece.
  ///
  /// In en, this message translates to:
  /// **'Earpiece'**
  String get testEarpiece;

  /// No description provided for @testMicrophone.
  ///
  /// In en, this message translates to:
  /// **'Microphone'**
  String get testMicrophone;

  /// No description provided for @testVibration.
  ///
  /// In en, this message translates to:
  /// **'Vibration'**
  String get testVibration;

  /// No description provided for @testCameras.
  ///
  /// In en, this message translates to:
  /// **'Cameras'**
  String get testCameras;

  /// No description provided for @testFlashlight.
  ///
  /// In en, this message translates to:
  /// **'Flashlight'**
  String get testFlashlight;

  /// No description provided for @testSensors.
  ///
  /// In en, this message translates to:
  /// **'Sensors'**
  String get testSensors;

  /// No description provided for @testButtons.
  ///
  /// In en, this message translates to:
  /// **'Buttons'**
  String get testButtons;

  /// No description provided for @testWifi.
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi'**
  String get testWifi;

  /// No description provided for @testBluetooth.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth'**
  String get testBluetooth;

  /// No description provided for @testGps.
  ///
  /// In en, this message translates to:
  /// **'GPS'**
  String get testGps;

  /// No description provided for @testFingerprint.
  ///
  /// In en, this message translates to:
  /// **'Fingerprint'**
  String get testFingerprint;

  /// No description provided for @testCharging.
  ///
  /// In en, this message translates to:
  /// **'Charging'**
  String get testCharging;

  /// No description provided for @testStorage.
  ///
  /// In en, this message translates to:
  /// **'Storage speed'**
  String get testStorage;

  /// No description provided for @monitorTitle.
  ///
  /// In en, this message translates to:
  /// **'Monitor'**
  String get monitorTitle;

  /// No description provided for @monitorBody.
  ///
  /// In en, this message translates to:
  /// **'Live charts for every part of your phone. Drag across a chart to read earlier values.'**
  String get monitorBody;

  /// No description provided for @monitorCpu.
  ///
  /// In en, this message translates to:
  /// **'Processor clock'**
  String get monitorCpu;

  /// No description provided for @monitorRam.
  ///
  /// In en, this message translates to:
  /// **'Memory use'**
  String get monitorRam;

  /// No description provided for @monitorBattery.
  ///
  /// In en, this message translates to:
  /// **'Battery current'**
  String get monitorBattery;

  /// No description provided for @monitorNet.
  ///
  /// In en, this message translates to:
  /// **'Network speed'**
  String get monitorNet;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @secAppearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get secAppearance;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @pureBlack.
  ///
  /// In en, this message translates to:
  /// **'Pure black'**
  String get pureBlack;

  /// No description provided for @pureBlackSub.
  ///
  /// In en, this message translates to:
  /// **'Saves power on AMOLED screens'**
  String get pureBlackSub;

  /// No description provided for @wallpaperColors.
  ///
  /// In en, this message translates to:
  /// **'Wallpaper colors'**
  String get wallpaperColors;

  /// No description provided for @wallpaperColorsSub.
  ///
  /// In en, this message translates to:
  /// **'Match the accent to your wallpaper (Android 12+)'**
  String get wallpaperColorsSub;

  /// No description provided for @secUnits.
  ///
  /// In en, this message translates to:
  /// **'Units'**
  String get secUnits;

  /// No description provided for @temperature.
  ///
  /// In en, this message translates to:
  /// **'Temperature'**
  String get temperature;

  /// No description provided for @secLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get secLanguage;

  /// No description provided for @langSystem.
  ///
  /// In en, this message translates to:
  /// **'Phone language'**
  String get langSystem;

  /// No description provided for @langEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get langEnglish;

  /// No description provided for @langBangla.
  ///
  /// In en, this message translates to:
  /// **'বাংলা'**
  String get langBangla;

  /// No description provided for @secLive.
  ///
  /// In en, this message translates to:
  /// **'Live data'**
  String get secLive;

  /// No description provided for @refreshRate.
  ///
  /// In en, this message translates to:
  /// **'Update interval'**
  String get refreshRate;

  /// No description provided for @seconds.
  ///
  /// In en, this message translates to:
  /// **'{value} s'**
  String seconds(String value);

  /// No description provided for @secPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get secPrivacy;

  /// No description provided for @privacyPermissions.
  ///
  /// In en, this message translates to:
  /// **'Privacy & permissions'**
  String get privacyPermissions;

  /// No description provided for @privacyPermissionsSub.
  ///
  /// In en, this message translates to:
  /// **'See what SystemX can access and why'**
  String get privacyPermissionsSub;

  /// No description provided for @secAbout.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get secAbout;

  /// No description provided for @version.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get version;

  /// No description provided for @licenses.
  ///
  /// In en, this message translates to:
  /// **'Open-source licenses'**
  String get licenses;

  /// No description provided for @replayIntro.
  ///
  /// In en, this message translates to:
  /// **'Show intro again'**
  String get replayIntro;

  /// No description provided for @privacyBanner.
  ///
  /// In en, this message translates to:
  /// **'Your data stays on this phone. No account, no ads tracking, nothing uploaded.'**
  String get privacyBanner;

  /// No description provided for @privacyIntro.
  ///
  /// In en, this message translates to:
  /// **'SystemX works without any of these. Turn on only what you need.'**
  String get privacyIntro;

  /// No description provided for @permNotifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get permNotifications;

  /// No description provided for @permNotificationsSub.
  ///
  /// In en, this message translates to:
  /// **'Live status and battery alerts'**
  String get permNotificationsSub;

  /// No description provided for @permLocation.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get permLocation;

  /// No description provided for @permLocationSub.
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi name and GPS test'**
  String get permLocationSub;

  /// No description provided for @permPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get permPhone;

  /// No description provided for @permPhoneSub.
  ///
  /// In en, this message translates to:
  /// **'SIM slots and signal details'**
  String get permPhoneSub;

  /// No description provided for @permCamera.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get permCamera;

  /// No description provided for @permCameraSub.
  ///
  /// In en, this message translates to:
  /// **'Only during the camera test'**
  String get permCameraSub;

  /// No description provided for @permMicrophone.
  ///
  /// In en, this message translates to:
  /// **'Microphone'**
  String get permMicrophone;

  /// No description provided for @permMicrophoneSub.
  ///
  /// In en, this message translates to:
  /// **'Only during the microphone test'**
  String get permMicrophoneSub;

  /// No description provided for @permAllow.
  ///
  /// In en, this message translates to:
  /// **'Allow'**
  String get permAllow;

  /// No description provided for @permNotNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get permNotNow;

  /// No description provided for @copied.
  ///
  /// In en, this message translates to:
  /// **'Copied {label}'**
  String copied(String label);

  /// No description provided for @notAvailable.
  ///
  /// In en, this message translates to:
  /// **'Not available on this device'**
  String get notAvailable;

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No description provided for @no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// No description provided for @on.
  ///
  /// In en, this message translates to:
  /// **'On'**
  String get on;

  /// No description provided for @off.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get off;

  /// No description provided for @none.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get none;

  /// No description provided for @unknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get unknown;

  /// No description provided for @supported.
  ///
  /// In en, this message translates to:
  /// **'Supported'**
  String get supported;

  /// No description provided for @notSupported.
  ///
  /// In en, this message translates to:
  /// **'Not supported'**
  String get notSupported;

  /// No description provided for @detected.
  ///
  /// In en, this message translates to:
  /// **'Detected'**
  String get detected;

  /// No description provided for @notDetected.
  ///
  /// In en, this message translates to:
  /// **'Not detected'**
  String get notDetected;

  /// No description provided for @encrypted.
  ///
  /// In en, this message translates to:
  /// **'Encrypted'**
  String get encrypted;

  /// No description provided for @notEncrypted.
  ///
  /// In en, this message translates to:
  /// **'Not encrypted'**
  String get notEncrypted;

  /// No description provided for @locked.
  ///
  /// In en, this message translates to:
  /// **'Locked'**
  String get locked;

  /// No description provided for @unlocked.
  ///
  /// In en, this message translates to:
  /// **'Unlocked'**
  String get unlocked;

  /// No description provided for @secGooglePlay.
  ///
  /// In en, this message translates to:
  /// **'Google Play'**
  String get secGooglePlay;

  /// No description provided for @secPlatform.
  ///
  /// In en, this message translates to:
  /// **'Platform'**
  String get secPlatform;

  /// No description provided for @secSession.
  ///
  /// In en, this message translates to:
  /// **'Session'**
  String get secSession;

  /// No description provided for @secCores.
  ///
  /// In en, this message translates to:
  /// **'Cores'**
  String get secCores;

  /// No description provided for @secCharging.
  ///
  /// In en, this message translates to:
  /// **'Charging'**
  String get secCharging;

  /// No description provided for @secCapacity.
  ///
  /// In en, this message translates to:
  /// **'Capacity'**
  String get secCapacity;

  /// No description provided for @secSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get secSettings;

  /// No description provided for @secMobile.
  ///
  /// In en, this message translates to:
  /// **'Mobile network'**
  String get secMobile;

  /// No description provided for @secVolume.
  ///
  /// In en, this message translates to:
  /// **'Storage volume'**
  String get secVolume;

  /// No description provided for @secDrm.
  ///
  /// In en, this message translates to:
  /// **'Video protection (DRM)'**
  String get secDrm;

  /// No description provided for @secAudio.
  ///
  /// In en, this message translates to:
  /// **'Audio'**
  String get secAudio;

  /// No description provided for @secVideoCodecs.
  ///
  /// In en, this message translates to:
  /// **'Video codecs'**
  String get secVideoCodecs;

  /// No description provided for @secAudioCodecs.
  ///
  /// In en, this message translates to:
  /// **'Audio codecs'**
  String get secAudioCodecs;

  /// No description provided for @secHardware.
  ///
  /// In en, this message translates to:
  /// **'Hardware'**
  String get secHardware;

  /// No description provided for @specModelName.
  ///
  /// In en, this message translates to:
  /// **'Model name'**
  String get specModelName;

  /// No description provided for @specManufacturer.
  ///
  /// In en, this message translates to:
  /// **'Manufacturer'**
  String get specManufacturer;

  /// No description provided for @specBrand.
  ///
  /// In en, this message translates to:
  /// **'Brand'**
  String get specBrand;

  /// No description provided for @specModel.
  ///
  /// In en, this message translates to:
  /// **'Model number'**
  String get specModel;

  /// No description provided for @specCodename.
  ///
  /// In en, this message translates to:
  /// **'Codename'**
  String get specCodename;

  /// No description provided for @specProduct.
  ///
  /// In en, this message translates to:
  /// **'Product'**
  String get specProduct;

  /// No description provided for @specBoard.
  ///
  /// In en, this message translates to:
  /// **'Board'**
  String get specBoard;

  /// No description provided for @specHardware.
  ///
  /// In en, this message translates to:
  /// **'Hardware'**
  String get specHardware;

  /// No description provided for @specDeviceType.
  ///
  /// In en, this message translates to:
  /// **'Device type'**
  String get specDeviceType;

  /// No description provided for @devicePhone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get devicePhone;

  /// No description provided for @deviceTablet.
  ///
  /// In en, this message translates to:
  /// **'Tablet'**
  String get deviceTablet;

  /// No description provided for @specAndroidVersion.
  ///
  /// In en, this message translates to:
  /// **'Android version'**
  String get specAndroidVersion;

  /// No description provided for @specApiLevel.
  ///
  /// In en, this message translates to:
  /// **'API level'**
  String get specApiLevel;

  /// No description provided for @specSecurityPatch.
  ///
  /// In en, this message translates to:
  /// **'Security patch'**
  String get specSecurityPatch;

  /// No description provided for @specBuildNumber.
  ///
  /// In en, this message translates to:
  /// **'Build number'**
  String get specBuildNumber;

  /// No description provided for @specBuildDate.
  ///
  /// In en, this message translates to:
  /// **'Build date'**
  String get specBuildDate;

  /// No description provided for @specBuildType.
  ///
  /// In en, this message translates to:
  /// **'Build type'**
  String get specBuildType;

  /// No description provided for @specIncremental.
  ///
  /// In en, this message translates to:
  /// **'Incremental version'**
  String get specIncremental;

  /// No description provided for @specFingerprint.
  ///
  /// In en, this message translates to:
  /// **'Build fingerprint'**
  String get specFingerprint;

  /// No description provided for @specPlayServices.
  ///
  /// In en, this message translates to:
  /// **'Google Play services'**
  String get specPlayServices;

  /// No description provided for @specPlayStore.
  ///
  /// In en, this message translates to:
  /// **'Play Store'**
  String get specPlayStore;

  /// No description provided for @specPlaySystemUpdate.
  ///
  /// In en, this message translates to:
  /// **'Google Play system update'**
  String get specPlaySystemUpdate;

  /// No description provided for @specKernel.
  ///
  /// In en, this message translates to:
  /// **'Kernel'**
  String get specKernel;

  /// No description provided for @specBootloader.
  ///
  /// In en, this message translates to:
  /// **'Bootloader'**
  String get specBootloader;

  /// No description provided for @specBaseband.
  ///
  /// In en, this message translates to:
  /// **'Baseband (modem)'**
  String get specBaseband;

  /// No description provided for @specRuntime.
  ///
  /// In en, this message translates to:
  /// **'Runtime'**
  String get specRuntime;

  /// No description provided for @specTreble.
  ///
  /// In en, this message translates to:
  /// **'Project Treble'**
  String get specTreble;

  /// No description provided for @specSeamlessUpdates.
  ///
  /// In en, this message translates to:
  /// **'Seamless (A/B) updates'**
  String get specSeamlessUpdates;

  /// No description provided for @specDynamicPartitions.
  ///
  /// In en, this message translates to:
  /// **'Dynamic partitions'**
  String get specDynamicPartitions;

  /// No description provided for @specEncryption.
  ///
  /// In en, this message translates to:
  /// **'Encryption'**
  String get specEncryption;

  /// No description provided for @specRoot.
  ///
  /// In en, this message translates to:
  /// **'Root access'**
  String get specRoot;

  /// No description provided for @specUptime.
  ///
  /// In en, this message translates to:
  /// **'Uptime'**
  String get specUptime;

  /// No description provided for @specLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get specLanguage;

  /// No description provided for @specTimezone.
  ///
  /// In en, this message translates to:
  /// **'Time zone'**
  String get specTimezone;

  /// No description provided for @specChip.
  ///
  /// In en, this message translates to:
  /// **'Chip'**
  String get specChip;

  /// No description provided for @specProcess.
  ///
  /// In en, this message translates to:
  /// **'Process node'**
  String get specProcess;

  /// No description provided for @specSocMaker.
  ///
  /// In en, this message translates to:
  /// **'Chip maker'**
  String get specSocMaker;

  /// No description provided for @specSocModel.
  ///
  /// In en, this message translates to:
  /// **'Chip model code'**
  String get specSocModel;

  /// No description provided for @specCores.
  ///
  /// In en, this message translates to:
  /// **'Cores'**
  String get specCores;

  /// No description provided for @specClusters.
  ///
  /// In en, this message translates to:
  /// **'Clusters'**
  String get specClusters;

  /// No description provided for @specCoreTypes.
  ///
  /// In en, this message translates to:
  /// **'Core types'**
  String get specCoreTypes;

  /// No description provided for @specGovernor.
  ///
  /// In en, this message translates to:
  /// **'Governor'**
  String get specGovernor;

  /// No description provided for @specArchitecture.
  ///
  /// In en, this message translates to:
  /// **'Architecture'**
  String get specArchitecture;

  /// No description provided for @specAbis.
  ///
  /// In en, this message translates to:
  /// **'Supported ABIs'**
  String get specAbis;

  /// No description provided for @specInstructions.
  ///
  /// In en, this message translates to:
  /// **'Instruction features'**
  String get specInstructions;

  /// No description provided for @coreOffline.
  ///
  /// In en, this message translates to:
  /// **'Offline (sleeping)'**
  String get coreOffline;

  /// No description provided for @specRenderer.
  ///
  /// In en, this message translates to:
  /// **'GPU'**
  String get specRenderer;

  /// No description provided for @specVendor.
  ///
  /// In en, this message translates to:
  /// **'Vendor'**
  String get specVendor;

  /// No description provided for @specOpenGlEs.
  ///
  /// In en, this message translates to:
  /// **'OpenGL ES'**
  String get specOpenGlEs;

  /// No description provided for @specGlDriver.
  ///
  /// In en, this message translates to:
  /// **'Driver version'**
  String get specGlDriver;

  /// No description provided for @specVulkan.
  ///
  /// In en, this message translates to:
  /// **'Vulkan'**
  String get specVulkan;

  /// No description provided for @specGlExtensions.
  ///
  /// In en, this message translates to:
  /// **'OpenGL extensions'**
  String get specGlExtensions;

  /// No description provided for @specInstalled.
  ///
  /// In en, this message translates to:
  /// **'Installed RAM'**
  String get specInstalled;

  /// No description provided for @specUsable.
  ///
  /// In en, this message translates to:
  /// **'Usable by Android'**
  String get specUsable;

  /// No description provided for @usableHint.
  ///
  /// In en, this message translates to:
  /// **'Part of the RAM is reserved for the modem and GPU'**
  String get usableHint;

  /// No description provided for @specInUse.
  ///
  /// In en, this message translates to:
  /// **'In use'**
  String get specInUse;

  /// No description provided for @specAvailable.
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get specAvailable;

  /// No description provided for @specLowMemoryAt.
  ///
  /// In en, this message translates to:
  /// **'Low-memory point'**
  String get specLowMemoryAt;

  /// No description provided for @lowMemoryHint.
  ///
  /// In en, this message translates to:
  /// **'Android starts closing background apps below this'**
  String get lowMemoryHint;

  /// No description provided for @specLowMemoryNow.
  ///
  /// In en, this message translates to:
  /// **'Low on memory now'**
  String get specLowMemoryNow;

  /// No description provided for @specSwap.
  ///
  /// In en, this message translates to:
  /// **'Swap (zRAM)'**
  String get specSwap;

  /// No description provided for @specSwapUsed.
  ///
  /// In en, this message translates to:
  /// **'Swap in use'**
  String get specSwapUsed;

  /// No description provided for @specTotal.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get specTotal;

  /// No description provided for @specUsed.
  ///
  /// In en, this message translates to:
  /// **'Used'**
  String get specUsed;

  /// No description provided for @specFree.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get specFree;

  /// No description provided for @specFileSystem.
  ///
  /// In en, this message translates to:
  /// **'File system'**
  String get specFileSystem;

  /// No description provided for @specVolumeType.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get specVolumeType;

  /// No description provided for @specState.
  ///
  /// In en, this message translates to:
  /// **'State'**
  String get specState;

  /// No description provided for @volumeInternal.
  ///
  /// In en, this message translates to:
  /// **'Internal'**
  String get volumeInternal;

  /// No description provided for @volumeRemovable.
  ///
  /// In en, this message translates to:
  /// **'Removable (SD card or USB)'**
  String get volumeRemovable;

  /// No description provided for @volumeOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get volumeOther;

  /// No description provided for @specLevel.
  ///
  /// In en, this message translates to:
  /// **'Level'**
  String get specLevel;

  /// No description provided for @specStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get specStatus;

  /// No description provided for @specPowerSource.
  ///
  /// In en, this message translates to:
  /// **'Power source'**
  String get specPowerSource;

  /// No description provided for @specHealth.
  ///
  /// In en, this message translates to:
  /// **'Health'**
  String get specHealth;

  /// No description provided for @specTemperature.
  ///
  /// In en, this message translates to:
  /// **'Temperature'**
  String get specTemperature;

  /// No description provided for @specVoltage.
  ///
  /// In en, this message translates to:
  /// **'Voltage'**
  String get specVoltage;

  /// No description provided for @specTechnology.
  ///
  /// In en, this message translates to:
  /// **'Technology'**
  String get specTechnology;

  /// No description provided for @specCurrentNow.
  ///
  /// In en, this message translates to:
  /// **'Current now'**
  String get specCurrentNow;

  /// No description provided for @specCurrentAvg.
  ///
  /// In en, this message translates to:
  /// **'Average current'**
  String get specCurrentAvg;

  /// No description provided for @specTimeToFull.
  ///
  /// In en, this message translates to:
  /// **'Time to full'**
  String get specTimeToFull;

  /// No description provided for @specCycleCount.
  ///
  /// In en, this message translates to:
  /// **'Charge cycles'**
  String get specCycleCount;

  /// No description provided for @cycleHint.
  ///
  /// In en, this message translates to:
  /// **'Reported by the battery'**
  String get cycleHint;

  /// No description provided for @specChargeCounter.
  ///
  /// In en, this message translates to:
  /// **'Charge counter'**
  String get specChargeCounter;

  /// No description provided for @specEstCapacity.
  ///
  /// In en, this message translates to:
  /// **'Estimated full capacity'**
  String get specEstCapacity;

  /// No description provided for @estCapacityHint.
  ///
  /// In en, this message translates to:
  /// **'Estimate, from the charge counter'**
  String get estCapacityHint;

  /// No description provided for @specDesignCapacity.
  ///
  /// In en, this message translates to:
  /// **'Design capacity'**
  String get specDesignCapacity;

  /// No description provided for @designCapacityHint.
  ///
  /// In en, this message translates to:
  /// **'From the system power profile; some makers leave it wrong'**
  String get designCapacityHint;

  /// No description provided for @batCharging.
  ///
  /// In en, this message translates to:
  /// **'Charging'**
  String get batCharging;

  /// No description provided for @batDischarging.
  ///
  /// In en, this message translates to:
  /// **'Discharging'**
  String get batDischarging;

  /// No description provided for @batNotCharging.
  ///
  /// In en, this message translates to:
  /// **'Plugged in, not charging'**
  String get batNotCharging;

  /// No description provided for @batFull.
  ///
  /// In en, this message translates to:
  /// **'Full'**
  String get batFull;

  /// No description provided for @healthGood.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get healthGood;

  /// No description provided for @healthOverheat.
  ///
  /// In en, this message translates to:
  /// **'Overheating'**
  String get healthOverheat;

  /// No description provided for @healthDead.
  ///
  /// In en, this message translates to:
  /// **'Dead'**
  String get healthDead;

  /// No description provided for @healthOverVoltage.
  ///
  /// In en, this message translates to:
  /// **'Over voltage'**
  String get healthOverVoltage;

  /// No description provided for @healthFailure.
  ///
  /// In en, this message translates to:
  /// **'Failure'**
  String get healthFailure;

  /// No description provided for @healthCold.
  ///
  /// In en, this message translates to:
  /// **'Too cold'**
  String get healthCold;

  /// No description provided for @plugBattery.
  ///
  /// In en, this message translates to:
  /// **'On battery'**
  String get plugBattery;

  /// No description provided for @plugAc.
  ///
  /// In en, this message translates to:
  /// **'Charger'**
  String get plugAc;

  /// No description provided for @plugUsb.
  ///
  /// In en, this message translates to:
  /// **'USB'**
  String get plugUsb;

  /// No description provided for @plugWireless.
  ///
  /// In en, this message translates to:
  /// **'Wireless'**
  String get plugWireless;

  /// No description provided for @plugDock.
  ///
  /// In en, this message translates to:
  /// **'Dock'**
  String get plugDock;

  /// No description provided for @specResolution.
  ///
  /// In en, this message translates to:
  /// **'Resolution'**
  String get specResolution;

  /// No description provided for @specSize.
  ///
  /// In en, this message translates to:
  /// **'Screen size'**
  String get specSize;

  /// No description provided for @sizeHint.
  ///
  /// In en, this message translates to:
  /// **'Calculated from the pixel density the screen reports'**
  String get sizeHint;

  /// No description provided for @specAspect.
  ///
  /// In en, this message translates to:
  /// **'Aspect ratio'**
  String get specAspect;

  /// No description provided for @specDensity.
  ///
  /// In en, this message translates to:
  /// **'Pixel density'**
  String get specDensity;

  /// No description provided for @specRefreshRate.
  ///
  /// In en, this message translates to:
  /// **'Refresh rate now'**
  String get specRefreshRate;

  /// No description provided for @specRefreshRates.
  ///
  /// In en, this message translates to:
  /// **'Supported refresh rates'**
  String get specRefreshRates;

  /// No description provided for @specHdr.
  ///
  /// In en, this message translates to:
  /// **'HDR'**
  String get specHdr;

  /// No description provided for @specWideColor.
  ///
  /// In en, this message translates to:
  /// **'Wide color'**
  String get specWideColor;

  /// No description provided for @specCutout.
  ///
  /// In en, this message translates to:
  /// **'Camera cutout'**
  String get specCutout;

  /// No description provided for @specBrightness.
  ///
  /// In en, this message translates to:
  /// **'Brightness level'**
  String get specBrightness;

  /// No description provided for @brightnessHint.
  ///
  /// In en, this message translates to:
  /// **'Raw value; the range depends on the maker'**
  String get brightnessHint;

  /// No description provided for @specTimeout.
  ///
  /// In en, this message translates to:
  /// **'Screen timeout'**
  String get specTimeout;

  /// No description provided for @specFontScale.
  ///
  /// In en, this message translates to:
  /// **'Font size'**
  String get specFontScale;

  /// No description provided for @specConnection.
  ///
  /// In en, this message translates to:
  /// **'Connection'**
  String get specConnection;

  /// No description provided for @specInternet.
  ///
  /// In en, this message translates to:
  /// **'Internet'**
  String get specInternet;

  /// No description provided for @netWorking.
  ///
  /// In en, this message translates to:
  /// **'Working'**
  String get netWorking;

  /// No description provided for @netNoInternet.
  ///
  /// In en, this message translates to:
  /// **'Connected, no internet'**
  String get netNoInternet;

  /// No description provided for @netMobile.
  ///
  /// In en, this message translates to:
  /// **'Mobile data'**
  String get netMobile;

  /// No description provided for @netNone.
  ///
  /// In en, this message translates to:
  /// **'Not connected'**
  String get netNone;

  /// No description provided for @netOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get netOther;

  /// No description provided for @specMetered.
  ///
  /// In en, this message translates to:
  /// **'Metered'**
  String get specMetered;

  /// No description provided for @specVpn.
  ///
  /// In en, this message translates to:
  /// **'VPN'**
  String get specVpn;

  /// No description provided for @specInterface.
  ///
  /// In en, this message translates to:
  /// **'Interface'**
  String get specInterface;

  /// No description provided for @specIpv4.
  ///
  /// In en, this message translates to:
  /// **'IPv4 address'**
  String get specIpv4;

  /// No description provided for @specIpv6.
  ///
  /// In en, this message translates to:
  /// **'IPv6 address'**
  String get specIpv6;

  /// No description provided for @specGateway.
  ///
  /// In en, this message translates to:
  /// **'Gateway'**
  String get specGateway;

  /// No description provided for @specDns.
  ///
  /// In en, this message translates to:
  /// **'DNS servers'**
  String get specDns;

  /// No description provided for @specPrivateDns.
  ///
  /// In en, this message translates to:
  /// **'Private DNS'**
  String get specPrivateDns;

  /// No description provided for @bandwidthHint.
  ///
  /// In en, this message translates to:
  /// **'Android\'s estimate of the connection\'s top speed, not a speed test'**
  String get bandwidthHint;

  /// No description provided for @specWifi.
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi'**
  String get specWifi;

  /// No description provided for @specWifiName.
  ///
  /// In en, this message translates to:
  /// **'Network name'**
  String get specWifiName;

  /// No description provided for @wifiNameHidden.
  ///
  /// In en, this message translates to:
  /// **'Hidden by Android'**
  String get wifiNameHidden;

  /// No description provided for @wifiNameHint.
  ///
  /// In en, this message translates to:
  /// **'Tap to allow Location and show it'**
  String get wifiNameHint;

  /// No description provided for @specSignal.
  ///
  /// In en, this message translates to:
  /// **'Signal'**
  String get specSignal;

  /// No description provided for @signalExcellent.
  ///
  /// In en, this message translates to:
  /// **'Excellent'**
  String get signalExcellent;

  /// No description provided for @signalGood.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get signalGood;

  /// No description provided for @signalFair.
  ///
  /// In en, this message translates to:
  /// **'Fair'**
  String get signalFair;

  /// No description provided for @signalWeak.
  ///
  /// In en, this message translates to:
  /// **'Weak'**
  String get signalWeak;

  /// No description provided for @specWifiStandard.
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi standard'**
  String get specWifiStandard;

  /// No description provided for @specFrequency.
  ///
  /// In en, this message translates to:
  /// **'Frequency'**
  String get specFrequency;

  /// No description provided for @specLinkSpeed.
  ///
  /// In en, this message translates to:
  /// **'Link speed'**
  String get specLinkSpeed;

  /// No description provided for @specOperator.
  ///
  /// In en, this message translates to:
  /// **'Operator'**
  String get specOperator;

  /// No description provided for @specCountry.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get specCountry;

  /// No description provided for @specRoaming.
  ///
  /// In en, this message translates to:
  /// **'Roaming'**
  String get specRoaming;

  /// No description provided for @specNetworkType.
  ///
  /// In en, this message translates to:
  /// **'Network type'**
  String get specNetworkType;

  /// No description provided for @needsPhone.
  ///
  /// In en, this message translates to:
  /// **'Needs Phone permission'**
  String get needsPhone;

  /// No description provided for @needsPhoneHint.
  ///
  /// In en, this message translates to:
  /// **'Tap to allow it and show SIM details'**
  String get needsPhoneHint;

  /// No description provided for @specSlots.
  ///
  /// In en, this message translates to:
  /// **'SIM slots'**
  String get specSlots;

  /// No description provided for @specSimState.
  ///
  /// In en, this message translates to:
  /// **'SIM status'**
  String get specSimState;

  /// No description provided for @specMccMnc.
  ///
  /// In en, this message translates to:
  /// **'MCC / MNC'**
  String get specMccMnc;

  /// No description provided for @specSimDetails.
  ///
  /// In en, this message translates to:
  /// **'SIM details'**
  String get specSimDetails;

  /// No description provided for @specCarrier.
  ///
  /// In en, this message translates to:
  /// **'Carrier'**
  String get specCarrier;

  /// No description provided for @specSimName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get specSimName;

  /// No description provided for @specSimType.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get specSimType;

  /// No description provided for @simPhysical.
  ///
  /// In en, this message translates to:
  /// **'Physical SIM'**
  String get simPhysical;

  /// No description provided for @specDataSim.
  ///
  /// In en, this message translates to:
  /// **'Used for mobile data'**
  String get specDataSim;

  /// No description provided for @simAbsent.
  ///
  /// In en, this message translates to:
  /// **'No SIM'**
  String get simAbsent;

  /// No description provided for @simPin.
  ///
  /// In en, this message translates to:
  /// **'PIN required'**
  String get simPin;

  /// No description provided for @simPuk.
  ///
  /// In en, this message translates to:
  /// **'PUK required'**
  String get simPuk;

  /// No description provided for @simLocked.
  ///
  /// In en, this message translates to:
  /// **'Network locked'**
  String get simLocked;

  /// No description provided for @simReady.
  ///
  /// In en, this message translates to:
  /// **'Ready'**
  String get simReady;

  /// No description provided for @simNotReady.
  ///
  /// In en, this message translates to:
  /// **'Not ready'**
  String get simNotReady;

  /// No description provided for @simDisabled.
  ///
  /// In en, this message translates to:
  /// **'Disabled'**
  String get simDisabled;

  /// No description provided for @simError.
  ///
  /// In en, this message translates to:
  /// **'Card error'**
  String get simError;

  /// No description provided for @cameraRear.
  ///
  /// In en, this message translates to:
  /// **'Rear camera'**
  String get cameraRear;

  /// No description provided for @cameraFront.
  ///
  /// In en, this message translates to:
  /// **'Front camera'**
  String get cameraFront;

  /// No description provided for @cameraExternal.
  ///
  /// In en, this message translates to:
  /// **'External camera'**
  String get cameraExternal;

  /// No description provided for @specSensorSize.
  ///
  /// In en, this message translates to:
  /// **'Sensor size'**
  String get specSensorSize;

  /// No description provided for @specAperture.
  ///
  /// In en, this message translates to:
  /// **'Aperture'**
  String get specAperture;

  /// No description provided for @specFocalLength.
  ///
  /// In en, this message translates to:
  /// **'Focal length'**
  String get specFocalLength;

  /// No description provided for @specOis.
  ///
  /// In en, this message translates to:
  /// **'Optical stabilization (OIS)'**
  String get specOis;

  /// No description provided for @specFlash.
  ///
  /// In en, this message translates to:
  /// **'Flash'**
  String get specFlash;

  /// No description provided for @specMaxVideo.
  ///
  /// In en, this message translates to:
  /// **'Maximum video resolution'**
  String get specMaxVideo;

  /// No description provided for @specRaw.
  ///
  /// In en, this message translates to:
  /// **'RAW photos'**
  String get specRaw;

  /// No description provided for @specCamera2Level.
  ///
  /// In en, this message translates to:
  /// **'Camera2 API level'**
  String get specCamera2Level;

  /// No description provided for @specMultiCamera.
  ///
  /// In en, this message translates to:
  /// **'Combines several lenses'**
  String get specMultiCamera;

  /// No description provided for @specCameraId.
  ///
  /// In en, this message translates to:
  /// **'Camera ID'**
  String get specCameraId;

  /// No description provided for @specWidevine.
  ///
  /// In en, this message translates to:
  /// **'Widevine level'**
  String get specWidevine;

  /// No description provided for @widevineL1Hint.
  ///
  /// In en, this message translates to:
  /// **'L1 allows HD and 4K streaming'**
  String get widevineL1Hint;

  /// No description provided for @specWidevineVersion.
  ///
  /// In en, this message translates to:
  /// **'Widevine version'**
  String get specWidevineVersion;

  /// No description provided for @specHdcp.
  ///
  /// In en, this message translates to:
  /// **'Max HDCP'**
  String get specHdcp;

  /// No description provided for @specAudioOutputs.
  ///
  /// In en, this message translates to:
  /// **'Audio outputs'**
  String get specAudioOutputs;

  /// No description provided for @specLowLatency.
  ///
  /// In en, this message translates to:
  /// **'Low-latency audio'**
  String get specLowLatency;

  /// No description provided for @specProAudio.
  ///
  /// In en, this message translates to:
  /// **'Pro audio'**
  String get specProAudio;

  /// No description provided for @specSpatial.
  ///
  /// In en, this message translates to:
  /// **'Spatial audio'**
  String get specSpatial;

  /// No description provided for @codecDecode.
  ///
  /// In en, this message translates to:
  /// **'Decode'**
  String get codecDecode;

  /// No description provided for @codecDecodeHw.
  ///
  /// In en, this message translates to:
  /// **'Decode (hardware)'**
  String get codecDecodeHw;

  /// No description provided for @codecDecodeSw.
  ///
  /// In en, this message translates to:
  /// **'Decode (software)'**
  String get codecDecodeSw;

  /// No description provided for @codecEncode.
  ///
  /// In en, this message translates to:
  /// **'Encode'**
  String get codecEncode;

  /// No description provided for @codecEncodeHw.
  ///
  /// In en, this message translates to:
  /// **'Encode (hardware)'**
  String get codecEncodeHw;

  /// No description provided for @codecEncodeSw.
  ///
  /// In en, this message translates to:
  /// **'Encode (software)'**
  String get codecEncodeSw;

  /// No description provided for @featUwb.
  ///
  /// In en, this message translates to:
  /// **'Ultra-wideband (UWB)'**
  String get featUwb;

  /// No description provided for @featIr.
  ///
  /// In en, this message translates to:
  /// **'IR blaster'**
  String get featIr;

  /// No description provided for @featUsbHost.
  ///
  /// In en, this message translates to:
  /// **'USB host (OTG)'**
  String get featUsbHost;

  /// No description provided for @featFingerprint.
  ///
  /// In en, this message translates to:
  /// **'Fingerprint'**
  String get featFingerprint;

  /// No description provided for @featFace.
  ///
  /// In en, this message translates to:
  /// **'Face unlock hardware'**
  String get featFace;

  /// No description provided for @featTelephony.
  ///
  /// In en, this message translates to:
  /// **'Mobile network'**
  String get featTelephony;

  /// No description provided for @featWifiRtt.
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi RTT (indoor location)'**
  String get featWifiRtt;

  /// No description provided for @featLe2m.
  ///
  /// In en, this message translates to:
  /// **'LE 2M PHY (faster)'**
  String get featLe2m;

  /// No description provided for @featLeCoded.
  ///
  /// In en, this message translates to:
  /// **'LE Coded PHY (long range)'**
  String get featLeCoded;

  /// No description provided for @featLeExtAdv.
  ///
  /// In en, this message translates to:
  /// **'LE extended advertising'**
  String get featLeExtAdv;

  /// No description provided for @specScreenLock.
  ///
  /// In en, this message translates to:
  /// **'Screen lock'**
  String get specScreenLock;

  /// No description provided for @lockSet.
  ///
  /// In en, this message translates to:
  /// **'Set'**
  String get lockSet;

  /// No description provided for @lockNotSet.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get lockNotSet;

  /// No description provided for @lockHint.
  ///
  /// In en, this message translates to:
  /// **'Anyone who picks up the phone can open it'**
  String get lockHint;

  /// No description provided for @specBiometrics.
  ///
  /// In en, this message translates to:
  /// **'Biometrics'**
  String get specBiometrics;

  /// No description provided for @bioEnrolled.
  ///
  /// In en, this message translates to:
  /// **'Enrolled'**
  String get bioEnrolled;

  /// No description provided for @bioNone.
  ///
  /// In en, this message translates to:
  /// **'Not set up'**
  String get bioNone;

  /// No description provided for @bioNoHardware.
  ///
  /// In en, this message translates to:
  /// **'No hardware'**
  String get bioNoHardware;

  /// No description provided for @specDevOptions.
  ///
  /// In en, this message translates to:
  /// **'Developer options'**
  String get specDevOptions;

  /// No description provided for @specUsbDebugging.
  ///
  /// In en, this message translates to:
  /// **'USB debugging'**
  String get specUsbDebugging;

  /// No description provided for @adbHint.
  ///
  /// In en, this message translates to:
  /// **'Turn off when you are not developing apps'**
  String get adbHint;

  /// No description provided for @specVerifiedBoot.
  ///
  /// In en, this message translates to:
  /// **'Verified boot'**
  String get specVerifiedBoot;

  /// No description provided for @monthsOld.
  ///
  /// In en, this message translates to:
  /// **'{months, plural, =0{This month} =1{1 month old} other{{months} months old}}'**
  String monthsOld(int months);

  /// No description provided for @coreN.
  ///
  /// In en, this message translates to:
  /// **'Core {index}'**
  String coreN(int index);

  /// No description provided for @maxFreq.
  ///
  /// In en, this message translates to:
  /// **'max {freq}'**
  String maxFreq(String freq);

  /// No description provided for @signalBars.
  ///
  /// In en, this message translates to:
  /// **'{level} of 4 bars'**
  String signalBars(int level);

  /// No description provided for @simN.
  ///
  /// In en, this message translates to:
  /// **'SIM {slot}'**
  String simN(int slot);

  /// No description provided for @sensorCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 sensor} other{{count} sensors}}'**
  String sensorCount(int count);

  /// No description provided for @coresCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 core} other{{count} cores}}'**
  String coresCount(int count);

  /// No description provided for @cyclesCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 cycle} other{{count} cycles}}'**
  String cyclesCount(int count);

  /// No description provided for @slotsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 slot} other{{count} slots}}'**
  String slotsCount(int count);

  /// No description provided for @camerasCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 camera} other{{count} cameras}}'**
  String camerasCount(int count);

  /// No description provided for @mainCamera.
  ///
  /// In en, this message translates to:
  /// **'{mp} main'**
  String mainCamera(String mp);

  /// No description provided for @codecsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 codec} other{{count} codecs}}'**
  String codecsCount(int count);

  /// No description provided for @checksPassed.
  ///
  /// In en, this message translates to:
  /// **'{passed} of {total} checks passed'**
  String checksPassed(int passed, int total);

  /// No description provided for @secAllFeatures.
  ///
  /// In en, this message translates to:
  /// **'All system features ({count})'**
  String secAllFeatures(int count);

  /// No description provided for @live.
  ///
  /// In en, this message translates to:
  /// **'Live'**
  String get live;

  /// No description provided for @securityPatchOn.
  ///
  /// In en, this message translates to:
  /// **'Security patch {date}'**
  String securityPatchOn(String date);

  /// No description provided for @specsUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Android didn\'t share this information on your phone.'**
  String get specsUnavailable;

  /// No description provided for @settingsUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Your phone doesn\'t have this settings screen.'**
  String get settingsUnavailable;

  /// No description provided for @shareSpecs.
  ///
  /// In en, this message translates to:
  /// **'Share spec sheet'**
  String get shareSpecs;

  /// No description provided for @clearSearch.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clearSearch;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Search every spec on this phone, like \"Vulkan\", \"5 GHz\" or \"patch\".'**
  String get searchHint;

  /// No description provided for @searchNoResults.
  ///
  /// In en, this message translates to:
  /// **'Nothing matches \"{query}\".'**
  String searchNoResults(String query);

  /// No description provided for @specSheetHeader.
  ///
  /// In en, this message translates to:
  /// **'{device} spec sheet ({date})'**
  String specSheetHeader(String device, String date);

  /// No description provided for @specSheetSubject.
  ///
  /// In en, this message translates to:
  /// **'{device} specs'**
  String specSheetSubject(String device);

  /// No description provided for @specSheetFooter.
  ///
  /// In en, this message translates to:
  /// **'Made with SystemX'**
  String get specSheetFooter;

  /// No description provided for @permLocationTitle.
  ///
  /// In en, this message translates to:
  /// **'Show the Wi-Fi name'**
  String get permLocationTitle;

  /// No description provided for @permLocationReason.
  ///
  /// In en, this message translates to:
  /// **'Android only shares the Wi-Fi network name with apps that have Location permission. SystemX uses it for this value and the GPS test, and never tracks where you are.'**
  String get permLocationReason;

  /// No description provided for @permPhoneTitle.
  ///
  /// In en, this message translates to:
  /// **'Show SIM details'**
  String get permPhoneTitle;

  /// No description provided for @permPhoneReason.
  ///
  /// In en, this message translates to:
  /// **'Phone permission lets SystemX read your SIM slots, carrier names and mobile network type. It can\'t make calls or read your phone number.'**
  String get permPhoneReason;

  /// No description provided for @permBlocked.
  ///
  /// In en, this message translates to:
  /// **'You turned this off earlier, so Android won\'t ask again. Open Settings › Permissions to allow it.'**
  String get permBlocked;

  /// No description provided for @permOpenSettings.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get permOpenSettings;

  /// No description provided for @statusAllowed.
  ///
  /// In en, this message translates to:
  /// **'Allowed'**
  String get statusAllowed;

  /// No description provided for @statusNotAllowed.
  ///
  /// In en, this message translates to:
  /// **'Not allowed'**
  String get statusNotAllowed;

  /// No description provided for @statusBlocked.
  ///
  /// In en, this message translates to:
  /// **'Off in settings'**
  String get statusBlocked;

  /// No description provided for @balanceTitle.
  ///
  /// In en, this message translates to:
  /// **'Balance and quick codes'**
  String get balanceTitle;

  /// No description provided for @balanceBody.
  ///
  /// In en, this message translates to:
  /// **'Tap a code to open your dialer with it filled in. Nothing is dialed until you press call.'**
  String get balanceBody;

  /// No description provided for @liveReading.
  ///
  /// In en, this message translates to:
  /// **'Live reading'**
  String get liveReading;

  /// No description provided for @sensorWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting for a reading. Some sensors only report when something changes, like covering the proximity sensor.'**
  String get sensorWaiting;

  /// No description provided for @sensorOnChange.
  ///
  /// In en, this message translates to:
  /// **'When the value changes'**
  String get sensorOnChange;

  /// No description provided for @sensorRange.
  ///
  /// In en, this message translates to:
  /// **'Maximum range'**
  String get sensorRange;

  /// No description provided for @sensorResolution.
  ///
  /// In en, this message translates to:
  /// **'Resolution'**
  String get sensorResolution;

  /// No description provided for @sensorPower.
  ///
  /// In en, this message translates to:
  /// **'Power use'**
  String get sensorPower;

  /// No description provided for @sensorRate.
  ///
  /// In en, this message translates to:
  /// **'Fastest rate'**
  String get sensorRate;

  /// No description provided for @sensorWakeUp.
  ///
  /// In en, this message translates to:
  /// **'Wake-up sensor'**
  String get sensorWakeUp;

  /// No description provided for @sensorWakeUpHint.
  ///
  /// In en, this message translates to:
  /// **'Can wake the phone from sleep to deliver a reading'**
  String get sensorWakeUpHint;

  /// No description provided for @sensorVersion.
  ///
  /// In en, this message translates to:
  /// **'Driver version'**
  String get sensorVersion;

  /// No description provided for @thermalLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get thermalLight;

  /// No description provided for @thermalModerate.
  ///
  /// In en, this message translates to:
  /// **'Moderate'**
  String get thermalModerate;

  /// No description provided for @thermalSevere.
  ///
  /// In en, this message translates to:
  /// **'Severe'**
  String get thermalSevere;

  /// No description provided for @thermalCritical.
  ///
  /// In en, this message translates to:
  /// **'Critical'**
  String get thermalCritical;

  /// No description provided for @thermalEmergency.
  ///
  /// In en, this message translates to:
  /// **'Emergency'**
  String get thermalEmergency;

  /// No description provided for @thermalShutdown.
  ///
  /// In en, this message translates to:
  /// **'Shutting down'**
  String get thermalShutdown;

  /// No description provided for @pause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get pause;

  /// No description provided for @resume.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get resume;

  /// No description provided for @paused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get paused;

  /// No description provided for @avgClock.
  ///
  /// In en, this message translates to:
  /// **'Average clock'**
  String get avgClock;

  /// No description provided for @loadEstimate.
  ///
  /// In en, this message translates to:
  /// **'Load (estimate)'**
  String get loadEstimate;

  /// No description provided for @chartClockLast60.
  ///
  /// In en, this message translates to:
  /// **'Average clock over the last 60 readings'**
  String get chartClockLast60;

  /// No description provided for @loadEstimateHint.
  ///
  /// In en, this message translates to:
  /// **'Android 8 and later hide real CPU usage from apps, so load is estimated from clock speeds.'**
  String get loadEstimateHint;

  /// No description provided for @chartCurrent.
  ///
  /// In en, this message translates to:
  /// **'Charge current'**
  String get chartCurrent;

  /// No description provided for @currentUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Your phone doesn\'t report charging current.'**
  String get currentUnavailable;

  /// No description provided for @chartTemperature.
  ///
  /// In en, this message translates to:
  /// **'Battery temperature'**
  String get chartTemperature;

  /// No description provided for @download.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get download;

  /// No description provided for @upload.
  ///
  /// In en, this message translates to:
  /// **'Upload'**
  String get upload;

  /// No description provided for @chartNetwork.
  ///
  /// In en, this message translates to:
  /// **'Network speed'**
  String get chartNetwork;

  /// No description provided for @networkSpeedHint.
  ///
  /// In en, this message translates to:
  /// **'All traffic on this phone, from every app. This is not a speed test.'**
  String get networkSpeedHint;

  /// No description provided for @thermalStatus.
  ///
  /// In en, this message translates to:
  /// **'Thermal status'**
  String get thermalStatus;

  /// No description provided for @thermalHeadroom.
  ///
  /// In en, this message translates to:
  /// **'Headroom before slowdown'**
  String get thermalHeadroom;

  /// No description provided for @chartBatteryTemp.
  ///
  /// In en, this message translates to:
  /// **'Battery temperature'**
  String get chartBatteryTemp;

  /// No description provided for @chartCpuTemp.
  ///
  /// In en, this message translates to:
  /// **'CPU temperature'**
  String get chartCpuTemp;

  /// No description provided for @cpuTempUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Your phone doesn\'t let apps read the CPU temperature. Battery temperature and thermal status are shown instead.'**
  String get cpuTempUnavailable;

  /// No description provided for @thermalHint.
  ///
  /// In en, this message translates to:
  /// **'When the phone gets hot, Android slows the processor to cool down. Headroom shows how close it is to that point.'**
  String get thermalHint;

  /// No description provided for @details.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get details;

  /// No description provided for @scoreGood.
  ///
  /// In en, this message translates to:
  /// **'Good health'**
  String get scoreGood;

  /// No description provided for @scoreFair.
  ///
  /// In en, this message translates to:
  /// **'Fair health'**
  String get scoreFair;

  /// No description provided for @scorePoor.
  ///
  /// In en, this message translates to:
  /// **'Needs attention'**
  String get scorePoor;

  /// No description provided for @noCheckupYet.
  ///
  /// In en, this message translates to:
  /// **'No checkup yet. Run one to include it in the score.'**
  String get noCheckupYet;

  /// No description provided for @scoreHow.
  ///
  /// In en, this message translates to:
  /// **'How the score works'**
  String get scoreHow;

  /// No description provided for @scoreExplain.
  ///
  /// In en, this message translates to:
  /// **'The score combines what your phone reports right now. Anything Android doesn\'t share is left out instead of guessed.'**
  String get scoreExplain;

  /// No description provided for @factorBattery.
  ///
  /// In en, this message translates to:
  /// **'Battery health'**
  String get factorBattery;

  /// No description provided for @factorTemperature.
  ///
  /// In en, this message translates to:
  /// **'Temperature'**
  String get factorTemperature;

  /// No description provided for @factorStorage.
  ///
  /// In en, this message translates to:
  /// **'Free storage'**
  String get factorStorage;

  /// No description provided for @factorMemory.
  ///
  /// In en, this message translates to:
  /// **'Free memory'**
  String get factorMemory;

  /// No description provided for @factorCheckup.
  ///
  /// In en, this message translates to:
  /// **'Last checkup'**
  String get factorCheckup;

  /// No description provided for @tipNoScreenLock.
  ///
  /// In en, this message translates to:
  /// **'No screen lock is set. Anyone who picks up your phone can open it.'**
  String get tipNoScreenLock;

  /// No description provided for @tipMemoryLow.
  ///
  /// In en, this message translates to:
  /// **'Memory is almost full, so Android is closing background apps.'**
  String get tipMemoryLow;

  /// No description provided for @tipOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get tipOpen;

  /// No description provided for @monitorTemp.
  ///
  /// In en, this message translates to:
  /// **'Temperature'**
  String get monitorTemp;

  /// No description provided for @weightN.
  ///
  /// In en, this message translates to:
  /// **'weight {weight}'**
  String weightN(int weight);

  /// No description provided for @tipBatteryHot.
  ///
  /// In en, this message translates to:
  /// **'Phone is warm ({temp}). Close heavy apps or take off the case for a while.'**
  String tipBatteryHot(String temp);

  /// No description provided for @tipStorageLow.
  ///
  /// In en, this message translates to:
  /// **'Storage is {percent}% full. Free up space to keep apps fast.'**
  String tipStorageLow(int percent);

  /// No description provided for @tipPatchOld.
  ///
  /// In en, this message translates to:
  /// **'Security patch is {months} months old. Check for a system update.'**
  String tipPatchOld(int months);

  /// No description provided for @tipUnplug.
  ///
  /// In en, this message translates to:
  /// **'Charged to {level}%. Unplugging around 80% slows battery wear.'**
  String tipUnplug(int level);

  /// No description provided for @permCameraTitle.
  ///
  /// In en, this message translates to:
  /// **'Test the cameras'**
  String get permCameraTitle;

  /// No description provided for @permCameraReason.
  ///
  /// In en, this message translates to:
  /// **'SystemX opens the camera only during the camera test. Photos stay on screen and are never saved or uploaded.'**
  String get permCameraReason;

  /// No description provided for @permMicTitle.
  ///
  /// In en, this message translates to:
  /// **'Test the microphone'**
  String get permMicTitle;

  /// No description provided for @permMicReason.
  ///
  /// In en, this message translates to:
  /// **'SystemX records a few seconds only during the microphone test, plays it back once, then discards it. Nothing is saved or uploaded.'**
  String get permMicReason;

  /// No description provided for @tDeadPixels.
  ///
  /// In en, this message translates to:
  /// **'Dead pixels'**
  String get tDeadPixels;

  /// No description provided for @tColorBanding.
  ///
  /// In en, this message translates to:
  /// **'Color banding'**
  String get tColorBanding;

  /// No description provided for @tBurnIn.
  ///
  /// In en, this message translates to:
  /// **'Burn-in'**
  String get tBurnIn;

  /// No description provided for @tMultiTouch.
  ///
  /// In en, this message translates to:
  /// **'Multi-touch'**
  String get tMultiTouch;

  /// No description provided for @tBrightness.
  ///
  /// In en, this message translates to:
  /// **'Brightness range'**
  String get tBrightness;

  /// No description provided for @tSpeakerMic.
  ///
  /// In en, this message translates to:
  /// **'Speaker to microphone'**
  String get tSpeakerMic;

  /// No description provided for @tHeadphones.
  ///
  /// In en, this message translates to:
  /// **'Wired headphones'**
  String get tHeadphones;

  /// No description provided for @tUsbAudio.
  ///
  /// In en, this message translates to:
  /// **'USB audio'**
  String get tUsbAudio;

  /// No description provided for @tVolumeUp.
  ///
  /// In en, this message translates to:
  /// **'Volume up button'**
  String get tVolumeUp;

  /// No description provided for @tVolumeDown.
  ///
  /// In en, this message translates to:
  /// **'Volume down button'**
  String get tVolumeDown;

  /// No description provided for @tRearCamera.
  ///
  /// In en, this message translates to:
  /// **'Rear camera'**
  String get tRearCamera;

  /// No description provided for @tFrontCamera.
  ///
  /// In en, this message translates to:
  /// **'Front camera'**
  String get tFrontCamera;

  /// No description provided for @tAccelerometer.
  ///
  /// In en, this message translates to:
  /// **'Accelerometer'**
  String get tAccelerometer;

  /// No description provided for @tGyroscope.
  ///
  /// In en, this message translates to:
  /// **'Gyroscope'**
  String get tGyroscope;

  /// No description provided for @tCompass.
  ///
  /// In en, this message translates to:
  /// **'Compass'**
  String get tCompass;

  /// No description provided for @tProximity.
  ///
  /// In en, this message translates to:
  /// **'Proximity sensor'**
  String get tProximity;

  /// No description provided for @tLight.
  ///
  /// In en, this message translates to:
  /// **'Light sensor'**
  String get tLight;

  /// No description provided for @tBarometer.
  ///
  /// In en, this message translates to:
  /// **'Barometer'**
  String get tBarometer;

  /// No description provided for @tMobileSignal.
  ///
  /// In en, this message translates to:
  /// **'Mobile signal'**
  String get tMobileSignal;

  /// No description provided for @gAudio.
  ///
  /// In en, this message translates to:
  /// **'Audio'**
  String get gAudio;

  /// No description provided for @gHaptics.
  ///
  /// In en, this message translates to:
  /// **'Haptics & buttons'**
  String get gHaptics;

  /// No description provided for @gConnectivity.
  ///
  /// In en, this message translates to:
  /// **'Connectivity'**
  String get gConnectivity;

  /// No description provided for @gBiometrics.
  ///
  /// In en, this message translates to:
  /// **'Biometrics'**
  String get gBiometrics;

  /// No description provided for @gPower.
  ///
  /// In en, this message translates to:
  /// **'Charging & storage'**
  String get gPower;

  /// No description provided for @automaticTests.
  ///
  /// In en, this message translates to:
  /// **'Automatic tests'**
  String get automaticTests;

  /// No description provided for @automaticTestsBody.
  ///
  /// In en, this message translates to:
  /// **'These run on their own. Keep the phone still and the room quiet for the speaker test.'**
  String get automaticTestsBody;

  /// No description provided for @bioNoDataNote.
  ///
  /// In en, this message translates to:
  /// **'Android checks your fingerprint or face. SystemX only learns whether it matched.'**
  String get bioNoDataNote;

  /// No description provided for @bioPromptTitle.
  ///
  /// In en, this message translates to:
  /// **'Biometrics test'**
  String get bioPromptTitle;

  /// No description provided for @bioPromptSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Touch the sensor or look at the screen'**
  String get bioPromptSubtitle;

  /// No description provided for @buttonDoesNothing.
  ///
  /// In en, this message translates to:
  /// **'The button does nothing'**
  String get buttonDoesNothing;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @checkupIntro.
  ///
  /// In en, this message translates to:
  /// **'Automatic tests run first. Then each test tells you what to do, and you can skip any of them.'**
  String get checkupIntro;

  /// No description provided for @checkupPrep.
  ///
  /// In en, this message translates to:
  /// **'Have wired headphones, a USB audio device and a charger nearby if you can. Location helps the GPS test.'**
  String get checkupPrep;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @fixAudio.
  ///
  /// In en, this message translates to:
  /// **'Clean the grille with a soft dry brush, remove any case or screen protector covering it, and test again.'**
  String get fixAudio;

  /// No description provided for @fixBiometrics.
  ///
  /// In en, this message translates to:
  /// **'Clean the sensor and your finger, re-enroll in Settings › Security, and test again.'**
  String get fixBiometrics;

  /// No description provided for @fixCamera.
  ///
  /// In en, this message translates to:
  /// **'Clean the lens and check nothing covers it. If the image stays blurry, the camera may need service.'**
  String get fixCamera;

  /// No description provided for @fixCharging.
  ///
  /// In en, this message translates to:
  /// **'Try another cable and charger, and clean the port gently with a wooden toothpick.'**
  String get fixCharging;

  /// No description provided for @fixConnectivity.
  ///
  /// In en, this message translates to:
  /// **'Turn it off and on in Quick Settings, restart the phone, and test again.'**
  String get fixConnectivity;

  /// No description provided for @fixConnector.
  ///
  /// In en, this message translates to:
  /// **'Clean the port and try another device.'**
  String get fixConnector;

  /// No description provided for @fixDisplay.
  ///
  /// In en, this message translates to:
  /// **'Restart the phone and test again. Marks that stay usually mean the screen needs service.'**
  String get fixDisplay;

  /// No description provided for @fixHaptics.
  ///
  /// In en, this message translates to:
  /// **'Restart the phone and test again. If it still fails, the part may need service.'**
  String get fixHaptics;

  /// No description provided for @fixSensor.
  ///
  /// In en, this message translates to:
  /// **'Remove the case, restart the phone and test again.'**
  String get fixSensor;

  /// No description provided for @fixStorage.
  ///
  /// In en, this message translates to:
  /// **'Free up some space and test again.'**
  String get fixStorage;

  /// No description provided for @flashOn.
  ///
  /// In en, this message translates to:
  /// **'Flashlight is on'**
  String get flashOn;

  /// No description provided for @flashTurningOn.
  ///
  /// In en, this message translates to:
  /// **'Turning on the flashlight…'**
  String get flashTurningOn;

  /// No description provided for @gpsStarting.
  ///
  /// In en, this message translates to:
  /// **'Looking for satellites…'**
  String get gpsStarting;

  /// No description provided for @holdPhone.
  ///
  /// In en, this message translates to:
  /// **'Hold the phone in your hand'**
  String get holdPhone;

  /// No description provided for @holdToEar.
  ///
  /// In en, this message translates to:
  /// **'Hold the phone to your ear, then tap Play tone'**
  String get holdToEar;

  /// No description provided for @iAccelerometer.
  ///
  /// In en, this message translates to:
  /// **'Tilt the phone to roll the ball into all four corners.'**
  String get iAccelerometer;

  /// No description provided for @iBiometrics.
  ///
  /// In en, this message translates to:
  /// **'Tap Start and use your fingerprint or face as you do to unlock.'**
  String get iBiometrics;

  /// No description provided for @iBrightness.
  ///
  /// In en, this message translates to:
  /// **'Watch the screen dim and brighten.'**
  String get iBrightness;

  /// No description provided for @iCharging.
  ///
  /// In en, this message translates to:
  /// **'Plug in a charger. SystemX measures the charging current for a few seconds.'**
  String get iCharging;

  /// No description provided for @iCompass.
  ///
  /// In en, this message translates to:
  /// **'Turn around slowly in a full circle while holding the phone flat.'**
  String get iCompass;

  /// No description provided for @iEarpiece.
  ///
  /// In en, this message translates to:
  /// **'This tone plays through the small speaker you hold to your ear on calls.'**
  String get iEarpiece;

  /// No description provided for @iFlashlight.
  ///
  /// In en, this message translates to:
  /// **'Look at the back of the phone.'**
  String get iFlashlight;

  /// No description provided for @iFrontCamera.
  ///
  /// In en, this message translates to:
  /// **'Point the front camera at your face, tap to focus, then take a photo.'**
  String get iFrontCamera;

  /// No description provided for @iGps.
  ///
  /// In en, this message translates to:
  /// **'Stand near a window or go outside. Finding satellites can take a minute.'**
  String get iGps;

  /// No description provided for @iGyroscope.
  ///
  /// In en, this message translates to:
  /// **'Rotate the phone in any direction, like turning a steering wheel.'**
  String get iGyroscope;

  /// No description provided for @iHeadphones.
  ///
  /// In en, this message translates to:
  /// **'Connect wired headphones: through the 3.5 mm jack, as USB-C headphones, or with a USB-C adapter.'**
  String get iHeadphones;

  /// No description provided for @iLight.
  ///
  /// In en, this message translates to:
  /// **'Cover the top of the screen with your hand, then uncover it or hold it under a light.'**
  String get iLight;

  /// No description provided for @iMicrophone.
  ///
  /// In en, this message translates to:
  /// **'Tap Record and say a few words. SystemX plays it back right away.'**
  String get iMicrophone;

  /// No description provided for @iMultiTouch.
  ///
  /// In en, this message translates to:
  /// **'Put as many fingers on the screen as you can.'**
  String get iMultiTouch;

  /// No description provided for @iProximity.
  ///
  /// In en, this message translates to:
  /// **'Cover the top of the screen near the earpiece with your hand, then move it away.'**
  String get iProximity;

  /// No description provided for @iRearCamera.
  ///
  /// In en, this message translates to:
  /// **'Point the rear camera at something with detail, tap to focus, then take a photo.'**
  String get iRearCamera;

  /// No description provided for @iSpeaker.
  ///
  /// In en, this message translates to:
  /// **'A tone plays through the loudspeaker.'**
  String get iSpeaker;

  /// No description provided for @iUsbAudio.
  ///
  /// In en, this message translates to:
  /// **'Connect USB-C headphones or a USB audio adapter.'**
  String get iUsbAudio;

  /// No description provided for @iVibration.
  ///
  /// In en, this message translates to:
  /// **'The phone vibrates in a short pattern.'**
  String get iVibration;

  /// No description provided for @iVolumeDown.
  ///
  /// In en, this message translates to:
  /// **'Press the volume down button.'**
  String get iVolumeDown;

  /// No description provided for @iVolumeUp.
  ///
  /// In en, this message translates to:
  /// **'Press the volume up button.'**
  String get iVolumeUp;

  /// No description provided for @itDoesntWork.
  ///
  /// In en, this message translates to:
  /// **'It doesn\'t recognize me'**
  String get itDoesntWork;

  /// No description provided for @keepGoing.
  ///
  /// In en, this message translates to:
  /// **'Keep going'**
  String get keepGoing;

  /// No description provided for @lastCheckup.
  ///
  /// In en, this message translates to:
  /// **'Last checkup'**
  String get lastCheckup;

  /// No description provided for @listen.
  ///
  /// In en, this message translates to:
  /// **'Listen'**
  String get listen;

  /// No description provided for @measuring.
  ///
  /// In en, this message translates to:
  /// **'Measuring…'**
  String get measuring;

  /// No description provided for @nBanding.
  ///
  /// In en, this message translates to:
  /// **'Visible color bands'**
  String get nBanding;

  /// No description provided for @nBluetoothOff.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth is off'**
  String get nBluetoothOff;

  /// No description provided for @nBrightnessBad.
  ///
  /// In en, this message translates to:
  /// **'Brightness didn\'t change smoothly'**
  String get nBrightnessBad;

  /// No description provided for @nBrightnessOk.
  ///
  /// In en, this message translates to:
  /// **'Full range works'**
  String get nBrightnessOk;

  /// No description provided for @nBurnIn.
  ///
  /// In en, this message translates to:
  /// **'Ghost images visible'**
  String get nBurnIn;

  /// No description provided for @nButtonNoResponse.
  ///
  /// In en, this message translates to:
  /// **'No response'**
  String get nButtonNoResponse;

  /// No description provided for @nCameraError.
  ///
  /// In en, this message translates to:
  /// **'The camera couldn\'t start'**
  String get nCameraError;

  /// No description provided for @nConnected.
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get nConnected;

  /// No description provided for @nCouldNotRead.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t read the hardware state'**
  String get nCouldNotRead;

  /// No description provided for @nDeadPixels.
  ///
  /// In en, this message translates to:
  /// **'Dots that don\'t change color'**
  String get nDeadPixels;

  /// No description provided for @nFlashBad.
  ///
  /// In en, this message translates to:
  /// **'Didn\'t light up'**
  String get nFlashBad;

  /// No description provided for @nFlashOk.
  ///
  /// In en, this message translates to:
  /// **'Lights up'**
  String get nFlashOk;

  /// No description provided for @nGpsNone.
  ///
  /// In en, this message translates to:
  /// **'No satellites found'**
  String get nGpsNone;

  /// No description provided for @nLoopFail.
  ///
  /// In en, this message translates to:
  /// **'The microphone didn\'t pick up the speaker tone'**
  String get nLoopFail;

  /// No description provided for @nMicError.
  ///
  /// In en, this message translates to:
  /// **'The microphone is busy or unavailable'**
  String get nMicError;

  /// No description provided for @nNfcOff.
  ///
  /// In en, this message translates to:
  /// **'NFC is off'**
  String get nNfcOff;

  /// No description provided for @nNoBiometrics.
  ///
  /// In en, this message translates to:
  /// **'No fingerprint or face hardware'**
  String get nNoBiometrics;

  /// No description provided for @nNoBluetooth.
  ///
  /// In en, this message translates to:
  /// **'No Bluetooth on this phone'**
  String get nNoBluetooth;

  /// No description provided for @nNoBurnIn.
  ///
  /// In en, this message translates to:
  /// **'No ghost images'**
  String get nNoBurnIn;

  /// No description provided for @nNoCharger.
  ///
  /// In en, this message translates to:
  /// **'No charger at hand'**
  String get nNoCharger;

  /// No description provided for @nNoDeadPixels.
  ///
  /// In en, this message translates to:
  /// **'No dead pixels'**
  String get nNoDeadPixels;

  /// No description provided for @nNoFrontCamera.
  ///
  /// In en, this message translates to:
  /// **'No front camera'**
  String get nNoFrontCamera;

  /// No description provided for @nNoHeadphones.
  ///
  /// In en, this message translates to:
  /// **'No headphones at hand'**
  String get nNoHeadphones;

  /// No description provided for @nNoNfc.
  ///
  /// In en, this message translates to:
  /// **'No NFC on this phone'**
  String get nNoNfc;

  /// No description provided for @nNoRearCamera.
  ///
  /// In en, this message translates to:
  /// **'No rear camera'**
  String get nNoRearCamera;

  /// No description provided for @nNoSensor.
  ///
  /// In en, this message translates to:
  /// **'This phone doesn\'t have this sensor'**
  String get nNoSensor;

  /// No description provided for @nNoSignal.
  ///
  /// In en, this message translates to:
  /// **'No mobile signal'**
  String get nNoSignal;

  /// No description provided for @nNoSignalInfo.
  ///
  /// In en, this message translates to:
  /// **'The phone doesn\'t report signal strength'**
  String get nNoSignalInfo;

  /// No description provided for @nNoSim.
  ///
  /// In en, this message translates to:
  /// **'No SIM card'**
  String get nNoSim;

  /// No description provided for @nNoUsbAudio.
  ///
  /// In en, this message translates to:
  /// **'No USB audio device at hand'**
  String get nNoUsbAudio;

  /// No description provided for @nNoneEnrolled.
  ///
  /// In en, this message translates to:
  /// **'No fingerprint or face is set up'**
  String get nNoneEnrolled;

  /// No description provided for @nNotRecognised.
  ///
  /// In en, this message translates to:
  /// **'Not recognized'**
  String get nNotRecognised;

  /// No description provided for @nOnNotConnected.
  ///
  /// In en, this message translates to:
  /// **'On, not connected'**
  String get nOnNotConnected;

  /// No description provided for @nPermissionDenied.
  ///
  /// In en, this message translates to:
  /// **'Permission not allowed'**
  String get nPermissionDenied;

  /// No description provided for @nPhotoBad.
  ///
  /// In en, this message translates to:
  /// **'Blurry or broken photo'**
  String get nPhotoBad;

  /// No description provided for @nPhotoOk.
  ///
  /// In en, this message translates to:
  /// **'Preview and photo work'**
  String get nPhotoOk;

  /// No description provided for @nRecognised.
  ///
  /// In en, this message translates to:
  /// **'Recognized'**
  String get nRecognised;

  /// No description provided for @nSensorNoResponse.
  ///
  /// In en, this message translates to:
  /// **'The sensor didn\'t respond'**
  String get nSensorNoResponse;

  /// No description provided for @nSensorResponds.
  ///
  /// In en, this message translates to:
  /// **'Responds to movement'**
  String get nSensorResponds;

  /// No description provided for @nSmooth.
  ///
  /// In en, this message translates to:
  /// **'Smooth gradients'**
  String get nSmooth;

  /// No description provided for @nStorageError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t write a test file'**
  String get nStorageError;

  /// No description provided for @nStorageMismatch.
  ///
  /// In en, this message translates to:
  /// **'Data read back didn\'t match'**
  String get nStorageMismatch;

  /// No description provided for @nToneHeard.
  ///
  /// In en, this message translates to:
  /// **'Tone heard'**
  String get nToneHeard;

  /// No description provided for @nToneNotHeard.
  ///
  /// In en, this message translates to:
  /// **'Tone not heard'**
  String get nToneNotHeard;

  /// No description provided for @nVeryQuiet.
  ///
  /// In en, this message translates to:
  /// **'Very quiet'**
  String get nVeryQuiet;

  /// No description provided for @nVibrationBad.
  ///
  /// In en, this message translates to:
  /// **'No vibration felt'**
  String get nVibrationBad;

  /// No description provided for @nVibrationOk.
  ///
  /// In en, this message translates to:
  /// **'Vibration felt'**
  String get nVibrationOk;

  /// No description provided for @nWifiOff.
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi is off'**
  String get nWifiOff;

  /// No description provided for @noChargerAtHand.
  ///
  /// In en, this message translates to:
  /// **'No charger at hand'**
  String get noChargerAtHand;

  /// No description provided for @noHeadphonesAtHand.
  ///
  /// In en, this message translates to:
  /// **'No headphones at hand'**
  String get noHeadphonesAtHand;

  /// No description provided for @noUsbAudioAtHand.
  ///
  /// In en, this message translates to:
  /// **'No USB audio at hand'**
  String get noUsbAudioAtHand;

  /// No description provided for @ofHundred.
  ///
  /// In en, this message translates to:
  /// **'of 100'**
  String get ofHundred;

  /// No description provided for @pastCheckups.
  ///
  /// In en, this message translates to:
  /// **'Past checkups'**
  String get pastCheckups;

  /// No description provided for @playAgain.
  ///
  /// In en, this message translates to:
  /// **'Play again'**
  String get playAgain;

  /// No description provided for @playTone.
  ///
  /// In en, this message translates to:
  /// **'Play tone'**
  String get playTone;

  /// No description provided for @playing.
  ///
  /// In en, this message translates to:
  /// **'Playing…'**
  String get playing;

  /// No description provided for @playingBack.
  ///
  /// In en, this message translates to:
  /// **'Playing it back…'**
  String get playingBack;

  /// No description provided for @pressTheButton.
  ///
  /// In en, this message translates to:
  /// **'Press the button'**
  String get pressTheButton;

  /// No description provided for @qBanding.
  ///
  /// In en, this message translates to:
  /// **'Do the colors fade smoothly, without stripes?'**
  String get qBanding;

  /// No description provided for @qBrightness.
  ///
  /// In en, this message translates to:
  /// **'Did the screen get dimmer and brighter?'**
  String get qBrightness;

  /// No description provided for @qBurnIn.
  ///
  /// In en, this message translates to:
  /// **'Did you see faint shapes that stay, like a status bar or keyboard?'**
  String get qBurnIn;

  /// No description provided for @qDeadPixels.
  ///
  /// In en, this message translates to:
  /// **'Did you see any dots that stayed black, white or a different color?'**
  String get qDeadPixels;

  /// No description provided for @qFeltVibration.
  ///
  /// In en, this message translates to:
  /// **'Did you feel the vibration?'**
  String get qFeltVibration;

  /// No description provided for @qFlashOn.
  ///
  /// In en, this message translates to:
  /// **'Is the flashlight shining?'**
  String get qFlashOn;

  /// No description provided for @qHeardTone.
  ///
  /// In en, this message translates to:
  /// **'Did you hear the tone clearly?'**
  String get qHeardTone;

  /// No description provided for @qHeardVoice.
  ///
  /// In en, this message translates to:
  /// **'Did you hear your voice clearly?'**
  String get qHeardVoice;

  /// No description provided for @qPhotoClear.
  ///
  /// In en, this message translates to:
  /// **'Is the photo clear and in focus?'**
  String get qPhotoClear;

  /// No description provided for @record3s.
  ///
  /// In en, this message translates to:
  /// **'Record 3 seconds'**
  String get record3s;

  /// No description provided for @recordAgain.
  ///
  /// In en, this message translates to:
  /// **'Record again'**
  String get recordAgain;

  /// No description provided for @recording.
  ///
  /// In en, this message translates to:
  /// **'Recording… speak now'**
  String get recording;

  /// No description provided for @reportDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Made on this phone by SystemX. Interactive results reflect the answers given during the checkup.'**
  String get reportDisclaimer;

  /// No description provided for @reportGreat.
  ///
  /// In en, this message translates to:
  /// **'Your phone is in great shape'**
  String get reportGreat;

  /// No description provided for @reportNeedsWork.
  ///
  /// In en, this message translates to:
  /// **'Some parts need attention'**
  String get reportNeedsWork;

  /// No description provided for @reportNotSaved.
  ///
  /// In en, this message translates to:
  /// **'Not saved'**
  String get reportNotSaved;

  /// No description provided for @reportOk.
  ///
  /// In en, this message translates to:
  /// **'Mostly good, with a few issues'**
  String get reportOk;

  /// No description provided for @reportPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get reportPhone;

  /// No description provided for @reportResults.
  ///
  /// In en, this message translates to:
  /// **'Results'**
  String get reportResults;

  /// No description provided for @reportSaved.
  ///
  /// In en, this message translates to:
  /// **'Report saved'**
  String get reportSaved;

  /// No description provided for @reportShareSubject.
  ///
  /// In en, this message translates to:
  /// **'SystemX checkup report'**
  String get reportShareSubject;

  /// No description provided for @reportTitle.
  ///
  /// In en, this message translates to:
  /// **'Checkup report'**
  String get reportTitle;

  /// No description provided for @retake.
  ///
  /// In en, this message translates to:
  /// **'Retake'**
  String get retake;

  /// No description provided for @savePdf.
  ///
  /// In en, this message translates to:
  /// **'Save PDF'**
  String get savePdf;

  /// No description provided for @sensorNotResponding.
  ///
  /// In en, this message translates to:
  /// **'The sensor doesn\'t respond'**
  String get sensorNotResponding;

  /// No description provided for @shareReport.
  ///
  /// In en, this message translates to:
  /// **'Share report'**
  String get shareReport;

  /// No description provided for @showAgain.
  ///
  /// In en, this message translates to:
  /// **'Show again'**
  String get showAgain;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @skippedByYou.
  ///
  /// In en, this message translates to:
  /// **'Skipped'**
  String get skippedByYou;

  /// No description provided for @speakAfterTap.
  ///
  /// In en, this message translates to:
  /// **'Tap Record 3 seconds, then speak'**
  String get speakAfterTap;

  /// No description provided for @start.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get start;

  /// No description provided for @statusFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get statusFailed;

  /// No description provided for @statusNotRun.
  ///
  /// In en, this message translates to:
  /// **'Not run'**
  String get statusNotRun;

  /// No description provided for @statusPassed.
  ///
  /// In en, this message translates to:
  /// **'Passed'**
  String get statusPassed;

  /// No description provided for @statusSkipped.
  ///
  /// In en, this message translates to:
  /// **'Skipped'**
  String get statusSkipped;

  /// No description provided for @stop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get stop;

  /// No description provided for @stopCheckupBody.
  ///
  /// In en, this message translates to:
  /// **'Results so far are saved in a report.'**
  String get stopCheckupBody;

  /// No description provided for @stopCheckupTitle.
  ///
  /// In en, this message translates to:
  /// **'Stop the checkup?'**
  String get stopCheckupTitle;

  /// No description provided for @takePhoto.
  ///
  /// In en, this message translates to:
  /// **'Take photo'**
  String get takePhoto;

  /// No description provided for @tapToContinue.
  ///
  /// In en, this message translates to:
  /// **'Tap to continue'**
  String get tapToContinue;

  /// No description provided for @testAgain.
  ///
  /// In en, this message translates to:
  /// **'Test again'**
  String get testAgain;

  /// No description provided for @testingAutomatically.
  ///
  /// In en, this message translates to:
  /// **'Testing…'**
  String get testingAutomatically;

  /// No description provided for @touchEveryZone.
  ///
  /// In en, this message translates to:
  /// **'Touch every square'**
  String get touchEveryZone;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get tryAgain;

  /// No description provided for @vibrateAgain.
  ///
  /// In en, this message translates to:
  /// **'Vibrate again'**
  String get vibrateAgain;

  /// No description provided for @waitingForCharger.
  ///
  /// In en, this message translates to:
  /// **'Waiting for a charger'**
  String get waitingForCharger;

  /// No description provided for @waitingToConnect.
  ///
  /// In en, this message translates to:
  /// **'Waiting for it to connect'**
  String get waitingToConnect;

  /// No description provided for @gpsSatellites.
  ///
  /// In en, this message translates to:
  /// **'{seen} satellites seen, {used} in use'**
  String gpsSatellites(int seen, int used);

  /// No description provided for @maxTouches.
  ///
  /// In en, this message translates to:
  /// **'Most at once: {count}'**
  String maxTouches(int count);

  /// No description provided for @nAllZones.
  ///
  /// In en, this message translates to:
  /// **'All {total} zones respond'**
  String nAllZones(int total);

  /// No description provided for @nSomeZones.
  ///
  /// In en, this message translates to:
  /// **'{hit} of {total} zones responded'**
  String nSomeZones(int hit, int total);

  /// No description provided for @nChargingDetected.
  ///
  /// In en, this message translates to:
  /// **'Detected ({source})'**
  String nChargingDetected(String source);

  /// No description provided for @nChargingPeak.
  ///
  /// In en, this message translates to:
  /// **'Detected ({source}), peak {peak} mA'**
  String nChargingPeak(String source, int peak);

  /// No description provided for @nGpsFix.
  ///
  /// In en, this message translates to:
  /// **'Location found, {used} satellites, ±{accuracy} m'**
  String nGpsFix(int used, int accuracy);

  /// No description provided for @nGpsNoFix.
  ///
  /// In en, this message translates to:
  /// **'{seen} satellites seen, no fix yet. Try outdoors.'**
  String nGpsNoFix(int seen);

  /// No description provided for @nImplausible.
  ///
  /// In en, this message translates to:
  /// **'Implausible reading: {value}'**
  String nImplausible(String value);

  /// No description provided for @nLoopOk.
  ///
  /// In en, this message translates to:
  /// **'Tone heard (+{db} dB)'**
  String nLoopOk(int db);

  /// No description provided for @nLuxRange.
  ///
  /// In en, this message translates to:
  /// **'{min}–{max} lx'**
  String nLuxRange(int min, int max);

  /// No description provided for @nPeakLevel.
  ///
  /// In en, this message translates to:
  /// **'Peak {db} dBFS'**
  String nPeakLevel(int db);

  /// No description provided for @nStorageSpeed.
  ///
  /// In en, this message translates to:
  /// **'Write {write} MB/s, read {read} MB/s'**
  String nStorageSpeed(int write, int read);

  /// No description provided for @nTouches.
  ///
  /// In en, this message translates to:
  /// **'Up to {count} touches at once'**
  String nTouches(int count);

  /// No description provided for @passedOf.
  ///
  /// In en, this message translates to:
  /// **'{passed} of {total} passed'**
  String passedOf(int passed, int total);

  /// No description provided for @progressOf.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total}'**
  String progressOf(int done, int total);

  /// No description provided for @reportCounts.
  ///
  /// In en, this message translates to:
  /// **'{passed} passed, {failed} failed, {skipped} skipped'**
  String reportCounts(int passed, int failed, int skipped);

  /// No description provided for @secondsElapsed.
  ///
  /// In en, this message translates to:
  /// **'{seconds} s'**
  String secondsElapsed(int seconds);

  /// No description provided for @nDetected.
  ///
  /// In en, this message translates to:
  /// **'Detected'**
  String get nDetected;

  /// No description provided for @nNoVibrator.
  ///
  /// In en, this message translates to:
  /// **'No vibration motor'**
  String get nNoVibrator;

  /// No description provided for @nButtonWorks.
  ///
  /// In en, this message translates to:
  /// **'Button works'**
  String get nButtonWorks;

  /// No description provided for @nNoFlash.
  ///
  /// In en, this message translates to:
  /// **'No flashlight on this phone'**
  String get nNoFlash;

  /// No description provided for @nLocationOff.
  ///
  /// In en, this message translates to:
  /// **'Skipped because Location is off'**
  String get nLocationOff;

  /// No description provided for @justNow.
  ///
  /// In en, this message translates to:
  /// **'just now'**
  String get justNow;

  /// No description provided for @minutesAgo.
  ///
  /// In en, this message translates to:
  /// **'{n} min ago'**
  String minutesAgo(int n);

  /// No description provided for @hoursAgo.
  ///
  /// In en, this message translates to:
  /// **'{n} h ago'**
  String hoursAgo(int n);

  /// No description provided for @daysAgo.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{yesterday} other{{n} days ago}}'**
  String daysAgo(int n);

  /// No description provided for @lastCheckupLine.
  ///
  /// In en, this message translates to:
  /// **'Last checkup {ago}\n{passed} of {total} passed'**
  String lastCheckupLine(String ago, int passed, int total);

  /// No description provided for @alertsTitle.
  ///
  /// In en, this message translates to:
  /// **'Alerts & Live status'**
  String get alertsTitle;

  /// No description provided for @alertsRowSub.
  ///
  /// In en, this message translates to:
  /// **'Charge alarm, battery and storage alerts, live notification'**
  String get alertsRowSub;

  /// No description provided for @alertsUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Alerts are not available on this phone.'**
  String get alertsUnavailable;

  /// No description provided for @alertsIntro.
  ///
  /// In en, this message translates to:
  /// **'Everything here is off until you turn it on. Each type has its own notification channel, so you can also mute it in Android settings.'**
  String get alertsIntro;

  /// No description provided for @secLiveStatus.
  ///
  /// In en, this message translates to:
  /// **'Live status'**
  String get secLiveStatus;

  /// No description provided for @secBatteryAlerts.
  ///
  /// In en, this message translates to:
  /// **'Battery'**
  String get secBatteryAlerts;

  /// No description provided for @secStorageAlerts.
  ///
  /// In en, this message translates to:
  /// **'Storage'**
  String get secStorageAlerts;

  /// No description provided for @secSummaries.
  ///
  /// In en, this message translates to:
  /// **'Summaries and reminders'**
  String get secSummaries;

  /// No description provided for @secAlerts.
  ///
  /// In en, this message translates to:
  /// **'Alerts'**
  String get secAlerts;

  /// No description provided for @liveStatus.
  ///
  /// In en, this message translates to:
  /// **'Live status notification'**
  String get liveStatus;

  /// No description provided for @liveStatusSub.
  ///
  /// In en, this message translates to:
  /// **'An ongoing notification with live battery, temperature, power, network and RAM.'**
  String get liveStatusSub;

  /// No description provided for @statusBarShows.
  ///
  /// In en, this message translates to:
  /// **'Status bar icon'**
  String get statusBarShows;

  /// No description provided for @chargeAlarm.
  ///
  /// In en, this message translates to:
  /// **'Charge alarm'**
  String get chargeAlarm;

  /// No description provided for @notifyAt.
  ///
  /// In en, this message translates to:
  /// **'Notify at'**
  String get notifyAt;

  /// No description provided for @chargingDone.
  ///
  /// In en, this message translates to:
  /// **'Charging finished'**
  String get chargingDone;

  /// No description provided for @chargingDoneSub.
  ///
  /// In en, this message translates to:
  /// **'With a summary of the charge'**
  String get chargingDoneSub;

  /// No description provided for @batteryLowAlert.
  ///
  /// In en, this message translates to:
  /// **'Battery low'**
  String get batteryLowAlert;

  /// No description provided for @batteryHotAlert.
  ///
  /// In en, this message translates to:
  /// **'Battery hot'**
  String get batteryHotAlert;

  /// No description provided for @storageAlert.
  ///
  /// In en, this message translates to:
  /// **'Storage almost full'**
  String get storageAlert;

  /// No description provided for @weeklySummary.
  ///
  /// In en, this message translates to:
  /// **'Weekly summary'**
  String get weeklySummary;

  /// No description provided for @weeklySummarySub.
  ///
  /// In en, this message translates to:
  /// **'Charges, hottest temperature and lowest level, every week'**
  String get weeklySummarySub;

  /// No description provided for @checkupReminder.
  ///
  /// In en, this message translates to:
  /// **'Monthly checkup reminder'**
  String get checkupReminder;

  /// No description provided for @checkupReminderSub.
  ///
  /// In en, this message translates to:
  /// **'When your last checkup is a month old'**
  String get checkupReminderSub;

  /// No description provided for @alertsFootnote.
  ///
  /// In en, this message translates to:
  /// **'Without live status, SystemX checks every 15 minutes, and every 2 minutes while charging. History is kept on this phone for 8 days.'**
  String get alertsFootnote;

  /// No description provided for @notificationsNeeded.
  ///
  /// In en, this message translates to:
  /// **'Notifications are off for SystemX, so this can\'t be turned on.'**
  String get notificationsNeeded;

  /// No description provided for @permNotifTitle.
  ///
  /// In en, this message translates to:
  /// **'Allow notifications'**
  String get permNotifTitle;

  /// No description provided for @permNotifReason.
  ///
  /// In en, this message translates to:
  /// **'SystemX only notifies you about the alerts you turn on here, and shows live status if you start it.'**
  String get permNotifReason;

  /// No description provided for @history.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get history;

  /// No description provided for @range24h.
  ///
  /// In en, this message translates to:
  /// **'24 h'**
  String get range24h;

  /// No description provided for @range7d.
  ///
  /// In en, this message translates to:
  /// **'7 days'**
  String get range7d;

  /// No description provided for @historyEmpty.
  ///
  /// In en, this message translates to:
  /// **'History builds up in the background. Check back in an hour.'**
  String get historyEmpty;

  /// No description provided for @chargingSessions.
  ///
  /// In en, this message translates to:
  /// **'Charging sessions'**
  String get chargingSessions;

  /// No description provided for @chargingSessionsSub.
  ///
  /// In en, this message translates to:
  /// **'Each charge with its speed and temperature'**
  String get chargingSessionsSub;

  /// No description provided for @sessionsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No charges recorded yet. Plug in your phone to start.'**
  String get sessionsEmpty;

  /// No description provided for @clearHistory.
  ///
  /// In en, this message translates to:
  /// **'Clear all history'**
  String get clearHistory;

  /// No description provided for @clearHistorySub.
  ///
  /// In en, this message translates to:
  /// **'Battery history, charging sessions and test results'**
  String get clearHistorySub;

  /// No description provided for @clearHistoryConfirm.
  ///
  /// In en, this message translates to:
  /// **'This deletes battery history, charging sessions and all test results from this phone. Settings are kept.'**
  String get clearHistoryConfirm;

  /// No description provided for @clear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clear;

  /// No description provided for @historyCleared.
  ///
  /// In en, this message translates to:
  /// **'History cleared'**
  String get historyCleared;

  /// No description provided for @chargeAlarmSub.
  ///
  /// In en, this message translates to:
  /// **'Notify when the battery reaches {level}%'**
  String chargeAlarmSub(int level);

  /// No description provided for @batteryLowSub.
  ///
  /// In en, this message translates to:
  /// **'Notify at {level}% when not charging'**
  String batteryLowSub(int level);

  /// No description provided for @batteryHotSub.
  ///
  /// In en, this message translates to:
  /// **'Notify at {temp}'**
  String batteryHotSub(String temp);

  /// No description provided for @storageAlertSub.
  ///
  /// In en, this message translates to:
  /// **'Notify when storage is {percent}% full'**
  String storageAlertSub(int percent);

  /// No description provided for @historyNote.
  ///
  /// In en, this message translates to:
  /// **'{count} readings, taken every 15 minutes in the background'**
  String historyNote(int count);

  /// No description provided for @wifiMeter.
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi signal meter'**
  String get wifiMeter;

  /// No description provided for @wifiMeterOff.
  ///
  /// In en, this message translates to:
  /// **'Connect to Wi-Fi to measure its signal.'**
  String get wifiMeterOff;

  /// No description provided for @wifiMeterHint.
  ///
  /// In en, this message translates to:
  /// **'Walk around slowly. The ring fills as the signal gets stronger, so you can find the best spot for working or placing your router.'**
  String get wifiMeterHint;

  /// No description provided for @bestHere.
  ///
  /// In en, this message translates to:
  /// **'Best so far'**
  String get bestHere;

  /// No description provided for @healthScoreSpoken.
  ///
  /// In en, this message translates to:
  /// **'Health score {score} of 100, {word}'**
  String healthScoreSpoken(int score, String word);

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get privacyPolicy;

  /// No description provided for @sendFeedback.
  ///
  /// In en, this message translates to:
  /// **'Send feedback'**
  String get sendFeedback;

  /// No description provided for @codeBalance.
  ///
  /// In en, this message translates to:
  /// **'Balance'**
  String get codeBalance;

  /// No description provided for @codeInternet.
  ///
  /// In en, this message translates to:
  /// **'Internet'**
  String get codeInternet;

  /// No description provided for @codeMinutes.
  ///
  /// In en, this message translates to:
  /// **'Minutes'**
  String get codeMinutes;

  /// No description provided for @codeSms.
  ///
  /// In en, this message translates to:
  /// **'SMS'**
  String get codeSms;

  /// No description provided for @codeOwnNumber.
  ///
  /// In en, this message translates to:
  /// **'My number'**
  String get codeOwnNumber;

  /// No description provided for @codeMenu.
  ///
  /// In en, this message translates to:
  /// **'Menu & offers'**
  String get codeMenu;

  /// No description provided for @codeEmergency.
  ///
  /// In en, this message translates to:
  /// **'Emergency balance'**
  String get codeEmergency;

  /// No description provided for @codeCare.
  ///
  /// In en, this message translates to:
  /// **'Customer care'**
  String get codeCare;

  /// No description provided for @specDeviceName.
  ///
  /// In en, this message translates to:
  /// **'Device name'**
  String get specDeviceName;

  /// No description provided for @specOemSkin.
  ///
  /// In en, this message translates to:
  /// **'Manufacturer UI'**
  String get specOemSkin;

  /// No description provided for @specLaunchedWith.
  ///
  /// In en, this message translates to:
  /// **'Launched with'**
  String get specLaunchedWith;

  /// No description provided for @specHwRevision.
  ///
  /// In en, this message translates to:
  /// **'Hardware revision'**
  String get specHwRevision;

  /// No description provided for @secSales.
  ///
  /// In en, this message translates to:
  /// **'Sales region'**
  String get secSales;

  /// No description provided for @specSalesCode.
  ///
  /// In en, this message translates to:
  /// **'Sales code'**
  String get specSalesCode;

  /// No description provided for @salesCodeHint.
  ///
  /// In en, this message translates to:
  /// **'The regional build code (CSC on Samsung phones)'**
  String get salesCodeHint;

  /// No description provided for @specSalesCountry.
  ///
  /// In en, this message translates to:
  /// **'Sales country'**
  String get specSalesCountry;

  /// No description provided for @specSalesRegion.
  ///
  /// In en, this message translates to:
  /// **'Region'**
  String get specSalesRegion;

  /// No description provided for @specProductLocale.
  ///
  /// In en, this message translates to:
  /// **'Default language'**
  String get specProductLocale;

  /// No description provided for @secIdentifiers.
  ///
  /// In en, this message translates to:
  /// **'Identifiers'**
  String get secIdentifiers;

  /// No description provided for @specAndroidId.
  ///
  /// In en, this message translates to:
  /// **'Android ID'**
  String get specAndroidId;

  /// No description provided for @androidIdHint.
  ///
  /// In en, this message translates to:
  /// **'Unique to this phone and app. Changes after a factory reset.'**
  String get androidIdHint;

  /// No description provided for @specImei.
  ///
  /// In en, this message translates to:
  /// **'IMEI and serial number'**
  String get specImei;

  /// No description provided for @imeiHint.
  ///
  /// In en, this message translates to:
  /// **'Android 10 and later shows these only to the phone\'s own apps. Tap to dial *#06#.'**
  String get imeiHint;

  /// No description provided for @specWarranty.
  ///
  /// In en, this message translates to:
  /// **'Knox warranty'**
  String get specWarranty;

  /// No description provided for @warrantyIntact.
  ///
  /// In en, this message translates to:
  /// **'Intact (0x0)'**
  String get warrantyIntact;

  /// No description provided for @warrantyVoid.
  ///
  /// In en, this message translates to:
  /// **'Void (0x1)'**
  String get warrantyVoid;

  /// No description provided for @warrantyHint.
  ///
  /// In en, this message translates to:
  /// **'Set permanently if unofficial software was ever installed'**
  String get warrantyHint;

  /// No description provided for @specCycleCountTracked.
  ///
  /// In en, this message translates to:
  /// **'Charge cycles (estimated)'**
  String get specCycleCountTracked;

  /// No description provided for @cycleTrackedHint.
  ///
  /// In en, this message translates to:
  /// **'Counted by SystemX from charging since {date}. This phone doesn\'t report the battery\'s own count.'**
  String cycleTrackedHint(String date);

  /// No description provided for @specSensorTotal.
  ///
  /// In en, this message translates to:
  /// **'Total sensors'**
  String get specSensorTotal;

  /// No description provided for @specSensorKinds.
  ///
  /// In en, this message translates to:
  /// **'Sensor types'**
  String get specSensorKinds;

  /// No description provided for @specSensorWakeUp.
  ///
  /// In en, this message translates to:
  /// **'Wake-up sensors'**
  String get specSensorWakeUp;

  /// No description provided for @specSensorVendor.
  ///
  /// In en, this message translates to:
  /// **'Manufacturer-specific'**
  String get specSensorVendor;

  /// No description provided for @sensorGroupMotion.
  ///
  /// In en, this message translates to:
  /// **'Motion'**
  String get sensorGroupMotion;

  /// No description provided for @sensorGroupPosition.
  ///
  /// In en, this message translates to:
  /// **'Position'**
  String get sensorGroupPosition;

  /// No description provided for @sensorGroupEnvironment.
  ///
  /// In en, this message translates to:
  /// **'Environment'**
  String get sensorGroupEnvironment;

  /// No description provided for @sensorGroupHealth.
  ///
  /// In en, this message translates to:
  /// **'Health'**
  String get sensorGroupHealth;

  /// No description provided for @sensorGroupOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get sensorGroupOther;

  /// No description provided for @appsTitle.
  ///
  /// In en, this message translates to:
  /// **'Apps'**
  String get appsTitle;

  /// No description provided for @appsEntry.
  ///
  /// In en, this message translates to:
  /// **'Installed apps'**
  String get appsEntry;

  /// No description provided for @appsEntryBody.
  ///
  /// In en, this message translates to:
  /// **'Size and cache of each app'**
  String get appsEntryBody;

  /// No description provided for @appsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 app} other{{count} apps}}'**
  String appsCount(int count);

  /// No description provided for @appsTotalSize.
  ///
  /// In en, this message translates to:
  /// **'Total size'**
  String get appsTotalSize;

  /// No description provided for @appsCacheTotal.
  ///
  /// In en, this message translates to:
  /// **'Cache'**
  String get appsCacheTotal;

  /// No description provided for @appsUsageTitle.
  ///
  /// In en, this message translates to:
  /// **'See app sizes'**
  String get appsUsageTitle;

  /// No description provided for @appsUsageBody.
  ///
  /// In en, this message translates to:
  /// **'Allow Usage access so SystemX can read how much storage each app and its cache use. Nothing leaves your phone.'**
  String get appsUsageBody;

  /// No description provided for @appsUsageButton.
  ///
  /// In en, this message translates to:
  /// **'Allow usage access'**
  String get appsUsageButton;

  /// No description provided for @appsCacheTitle.
  ///
  /// In en, this message translates to:
  /// **'Clearing cache'**
  String get appsCacheTitle;

  /// No description provided for @appsCacheBody.
  ///
  /// In en, this message translates to:
  /// **'Android doesn\'t let one app clear other apps\' cache. Tap an app, then Storage, then Clear cache. Your phone\'s storage manager can also free space in one place.'**
  String get appsCacheBody;

  /// No description provided for @appsFreeUp.
  ///
  /// In en, this message translates to:
  /// **'Free up space'**
  String get appsFreeUp;

  /// No description provided for @appsSortSize.
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get appsSortSize;

  /// No description provided for @appsSortCache.
  ///
  /// In en, this message translates to:
  /// **'Cache'**
  String get appsSortCache;

  /// No description provided for @appsSortName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get appsSortName;

  /// No description provided for @appsSortRecent.
  ///
  /// In en, this message translates to:
  /// **'Updated'**
  String get appsSortRecent;

  /// No description provided for @appsShowSystem.
  ///
  /// In en, this message translates to:
  /// **'System apps'**
  String get appsShowSystem;

  /// No description provided for @appsSizeLine.
  ///
  /// In en, this message translates to:
  /// **'{size}, cache {cache}'**
  String appsSizeLine(String size, String cache);

  /// No description provided for @appsSearch.
  ///
  /// In en, this message translates to:
  /// **'Search apps'**
  String get appsSearch;

  /// No description provided for @appsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No apps match'**
  String get appsEmpty;

  /// No description provided for @bhTitle.
  ///
  /// In en, this message translates to:
  /// **'Battery health'**
  String get bhTitle;

  /// No description provided for @bhEntry.
  ///
  /// In en, this message translates to:
  /// **'Battery health'**
  String get bhEntry;

  /// No description provided for @bhEntryBody.
  ///
  /// In en, this message translates to:
  /// **'Measured capacity and drain per hour'**
  String get bhEntryBody;

  /// No description provided for @bhBasedOn.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Based on 1 measured charge} other{Based on {count} measured charges}}'**
  String bhBasedOn(int count);

  /// No description provided for @bhNotYet.
  ///
  /// In en, this message translates to:
  /// **'Not measured yet. A measurement is taken each time you charge by 15% or more while SystemX\'s background features are on.'**
  String get bhNotYet;

  /// No description provided for @bhNoCounter.
  ///
  /// In en, this message translates to:
  /// **'This phone doesn\'t report its battery charge counter, so capacity can\'t be measured.'**
  String get bhNoCounter;

  /// No description provided for @bhTrend.
  ///
  /// In en, this message translates to:
  /// **'Measured capacity by charge'**
  String get bhTrend;

  /// No description provided for @bhDrain.
  ///
  /// In en, this message translates to:
  /// **'Drain per hour (last 7 days)'**
  String get bhDrain;

  /// No description provided for @bhScreenOn.
  ///
  /// In en, this message translates to:
  /// **'Screen on'**
  String get bhScreenOn;

  /// No description provided for @bhStandby.
  ///
  /// In en, this message translates to:
  /// **'Standby'**
  String get bhStandby;

  /// No description provided for @bhPerHour.
  ///
  /// In en, this message translates to:
  /// **'{rate}% per hour'**
  String bhPerHour(String rate);

  /// No description provided for @bhHours.
  ///
  /// In en, this message translates to:
  /// **'{hours} h measured'**
  String bhHours(String hours);

  /// No description provided for @bhCollecting.
  ///
  /// In en, this message translates to:
  /// **'Collecting data'**
  String get bhCollecting;

  /// No description provided for @bhDrainNote.
  ///
  /// In en, this message translates to:
  /// **'Estimates from SystemX\'s background readings, not a prediction of remaining battery life. They become more reliable after 3+ hours of each; with live status on, readings are more frequent.'**
  String get bhDrainNote;

  /// No description provided for @bhHow.
  ///
  /// In en, this message translates to:
  /// **'How this works: each charge of 15% or more is measured with the battery\'s own charge counter (charge that went in ÷ percent gained). The estimate is the middle value of the last 5 measurements. It is an estimate, not a hardware test: heat, fast charging and the phone\'s calibration can move it a few percent either way.'**
  String get bhHow;

  /// No description provided for @toolsTitle.
  ///
  /// In en, this message translates to:
  /// **'Tools'**
  String get toolsTitle;

  /// No description provided for @stTitle.
  ///
  /// In en, this message translates to:
  /// **'CPU stress test'**
  String get stTitle;

  /// No description provided for @stEntryBody.
  ///
  /// In en, this message translates to:
  /// **'Does it slow down when hot?'**
  String get stEntryBody;

  /// No description provided for @stIntro.
  ///
  /// In en, this message translates to:
  /// **'Runs every processor core at full speed and watches whether performance holds as the phone warms up.'**
  String get stIntro;

  /// No description provided for @stSafety.
  ///
  /// In en, this message translates to:
  /// **'The phone will get warm. The test stops on its own if the battery reaches 45 °C, Android reports severe heat, the battery drops below 15%, or you leave this screen. Stop it any time.'**
  String get stSafety;

  /// No description provided for @stMinutes.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 minute} other{{count} minutes}}'**
  String stMinutes(int count);

  /// No description provided for @stStart.
  ///
  /// In en, this message translates to:
  /// **'Start test'**
  String get stStart;

  /// No description provided for @stAgain.
  ///
  /// In en, this message translates to:
  /// **'Run again'**
  String get stAgain;

  /// No description provided for @stStop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get stStop;

  /// No description provided for @stRefusedHot.
  ///
  /// In en, this message translates to:
  /// **'The phone is already warm. Let it cool down for a few minutes, then try again.'**
  String get stRefusedHot;

  /// No description provided for @stRefusedBattery.
  ///
  /// In en, this message translates to:
  /// **'Battery is below 20%. Charge it first, or plug in the charger.'**
  String get stRefusedBattery;

  /// No description provided for @stRunning.
  ///
  /// In en, this message translates to:
  /// **'Running, {seconds} s left'**
  String stRunning(int seconds);

  /// No description provided for @stPerformance.
  ///
  /// In en, this message translates to:
  /// **'Performance'**
  String get stPerformance;

  /// No description provided for @stPerfAxis.
  ///
  /// In en, this message translates to:
  /// **'Performance (start = 100%)'**
  String get stPerfAxis;

  /// No description provided for @stTempAxis.
  ///
  /// In en, this message translates to:
  /// **'Battery temperature'**
  String get stTempAxis;

  /// No description provided for @stSteady.
  ///
  /// In en, this message translates to:
  /// **'Stays fast under load'**
  String get stSteady;

  /// No description provided for @stSteadyBody.
  ///
  /// In en, this message translates to:
  /// **'Performance held steady as the phone warmed up.'**
  String get stSteadyBody;

  /// No description provided for @stSlight.
  ///
  /// In en, this message translates to:
  /// **'Slows down a little when hot'**
  String get stSlight;

  /// No description provided for @stSlightBody.
  ///
  /// In en, this message translates to:
  /// **'The phone eased off to stay cool. This is normal for most phones.'**
  String get stSlightBody;

  /// No description provided for @stThrottles.
  ///
  /// In en, this message translates to:
  /// **'Slows down a lot when hot'**
  String get stThrottles;

  /// No description provided for @stThrottlesBody.
  ///
  /// In en, this message translates to:
  /// **'Performance dropped noticeably as it warmed up. Long games or video calls may stutter, especially in a case or while charging.'**
  String get stThrottlesBody;

  /// No description provided for @stTooShort.
  ///
  /// In en, this message translates to:
  /// **'Not enough data'**
  String get stTooShort;

  /// No description provided for @stTooShortBody.
  ///
  /// In en, this message translates to:
  /// **'The test needs at least 30 seconds to give a result.'**
  String get stTooShortBody;

  /// No description provided for @stStoppedHot.
  ///
  /// In en, this message translates to:
  /// **'Stopped early to protect the phone: it got too warm.'**
  String get stStoppedHot;

  /// No description provided for @stStoppedBattery.
  ///
  /// In en, this message translates to:
  /// **'Stopped early: the battery is low.'**
  String get stStoppedBattery;

  /// No description provided for @stStoppedLeft.
  ///
  /// In en, this message translates to:
  /// **'Stopped because the app went to the background.'**
  String get stStoppedLeft;

  /// No description provided for @stStoppedError.
  ///
  /// In en, this message translates to:
  /// **'Stopped: readings weren\'t available.'**
  String get stStoppedError;

  /// No description provided for @stRetained.
  ///
  /// In en, this message translates to:
  /// **'Performance at the end'**
  String get stRetained;

  /// No description provided for @stBatteryTemp.
  ///
  /// In en, this message translates to:
  /// **'Battery temperature'**
  String get stBatteryTemp;

  /// No description provided for @stCpuPeak.
  ///
  /// In en, this message translates to:
  /// **'Highest processor temperature'**
  String get stCpuPeak;

  /// No description provided for @stDuration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get stDuration;

  /// No description provided for @stSeconds.
  ///
  /// In en, this message translates to:
  /// **'{seconds} s'**
  String stSeconds(int seconds);

  /// No description provided for @rrTitle.
  ///
  /// In en, this message translates to:
  /// **'Refresh rate test'**
  String get rrTitle;

  /// No description provided for @rrEntryBody.
  ///
  /// In en, this message translates to:
  /// **'How smoothly the screen really redraws'**
  String get rrEntryBody;

  /// No description provided for @rrIntro.
  ///
  /// In en, this message translates to:
  /// **'Counts how many times per second the screen redraws while the bar moves. SystemX asks for the display\'s fastest mode first.'**
  String get rrIntro;

  /// No description provided for @rrStart.
  ///
  /// In en, this message translates to:
  /// **'Measure'**
  String get rrStart;

  /// No description provided for @rrMeasuring.
  ///
  /// In en, this message translates to:
  /// **'Measuring…'**
  String get rrMeasuring;

  /// No description provided for @rrMeasured.
  ///
  /// In en, this message translates to:
  /// **'Measured refresh rate'**
  String get rrMeasured;

  /// No description provided for @rrMatches.
  ///
  /// In en, this message translates to:
  /// **'Matches what the display supports.'**
  String get rrMatches;

  /// No description provided for @rrLower.
  ///
  /// In en, this message translates to:
  /// **'Lower than the {max} Hz the display supports. Battery saver, adaptive refresh or the phone\'s settings may be limiting it.'**
  String rrLower(String max);

  /// No description provided for @rrReported.
  ///
  /// In en, this message translates to:
  /// **'Highest rate the display reports'**
  String get rrReported;

  /// No description provided for @trTitle.
  ///
  /// In en, this message translates to:
  /// **'Touch response test'**
  String get trTitle;

  /// No description provided for @trEntryBody.
  ///
  /// In en, this message translates to:
  /// **'How often touch positions reach apps'**
  String get trEntryBody;

  /// No description provided for @trIntro.
  ///
  /// In en, this message translates to:
  /// **'Move a finger around the box below without lifting it.'**
  String get trIntro;

  /// No description provided for @trDraw.
  ///
  /// In en, this message translates to:
  /// **'Draw here'**
  String get trDraw;

  /// No description provided for @trNow.
  ///
  /// In en, this message translates to:
  /// **'Touch rate'**
  String get trNow;

  /// No description provided for @trBest.
  ///
  /// In en, this message translates to:
  /// **'Highest'**
  String get trBest;

  /// No description provided for @trNote.
  ///
  /// In en, this message translates to:
  /// **'This is the rate apps receive touch positions. The \"touch sampling rate\" in phone ads can be higher, as some of it is used inside Android.'**
  String get trNote;

  /// No description provided for @upTitle.
  ///
  /// In en, this message translates to:
  /// **'Used phone check'**
  String get upTitle;

  /// No description provided for @upEntryBody.
  ///
  /// In en, this message translates to:
  /// **'Check a phone before you buy it'**
  String get upEntryBody;

  /// No description provided for @upIntro.
  ///
  /// In en, this message translates to:
  /// **'This assessment helps you evaluate a pre-owned phone before purchase. It reviews software integrity and battery condition, guides you through a hardware checkup, and lists the points to confirm with the seller.'**
  String get upIntro;

  /// No description provided for @upHardwareTitle.
  ///
  /// In en, this message translates to:
  /// **'Hardware checkup'**
  String get upHardwareTitle;

  /// No description provided for @upHardwareNone.
  ///
  /// In en, this message translates to:
  /// **'Tests the screen, touch, speakers, microphone, cameras, sensors, connectivity and charging. Takes about 6 minutes; each step is explained.'**
  String get upHardwareNone;

  /// No description provided for @upRunCheckup.
  ///
  /// In en, this message translates to:
  /// **'Run hardware checkup'**
  String get upRunCheckup;

  /// No description provided for @upRunAgain.
  ///
  /// In en, this message translates to:
  /// **'Run again'**
  String get upRunAgain;

  /// No description provided for @upResults.
  ///
  /// In en, this message translates to:
  /// **'Results'**
  String get upResults;

  /// No description provided for @upGroupSoftware.
  ///
  /// In en, this message translates to:
  /// **'Software'**
  String get upGroupSoftware;

  /// No description provided for @upGroupBattery.
  ///
  /// In en, this message translates to:
  /// **'Battery'**
  String get upGroupBattery;

  /// No description provided for @upGroupHardware.
  ///
  /// In en, this message translates to:
  /// **'Hardware'**
  String get upGroupHardware;

  /// No description provided for @upClean.
  ///
  /// In en, this message translates to:
  /// **'No problems found'**
  String get upClean;

  /// No description provided for @upCleanBody.
  ///
  /// In en, this message translates to:
  /// **'All checks passed. Complete the buyer\'s checklist before you pay.'**
  String get upCleanBody;

  /// No description provided for @upCheckFirst.
  ///
  /// In en, this message translates to:
  /// **'Check these before buying'**
  String get upCheckFirst;

  /// No description provided for @upCheckFirstBody.
  ///
  /// In en, this message translates to:
  /// **'No faults were found, but some items deserve a closer look before you buy.'**
  String get upCheckFirstBody;

  /// No description provided for @upProblems.
  ///
  /// In en, this message translates to:
  /// **'Problems found'**
  String get upProblems;

  /// No description provided for @upProblemsBody.
  ///
  /// In en, this message translates to:
  /// **'One or more checks found a fault. Review each item below and discuss it with the seller.'**
  String get upProblemsBody;

  /// No description provided for @upIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Run the hardware checkup to finish'**
  String get upIncomplete;

  /// No description provided for @upIncompleteBody.
  ///
  /// In en, this message translates to:
  /// **'Software and battery checks are complete. Run the hardware checkup to test the screen, speakers, cameras, sensors and more.'**
  String get upIncompleteBody;

  /// No description provided for @upStorage.
  ///
  /// In en, this message translates to:
  /// **'Storage'**
  String get upStorage;

  /// No description provided for @upRam.
  ///
  /// In en, this message translates to:
  /// **'RAM'**
  String get upRam;

  /// No description provided for @upRegion.
  ///
  /// In en, this message translates to:
  /// **'Sales region'**
  String get upRegion;

  /// No description provided for @upRoot.
  ///
  /// In en, this message translates to:
  /// **'Root access'**
  String get upRoot;

  /// No description provided for @upRootOk.
  ///
  /// In en, this message translates to:
  /// **'Not detected'**
  String get upRootOk;

  /// No description provided for @upRootBad.
  ///
  /// In en, this message translates to:
  /// **'Detected: the system has been modified. Banking apps may refuse to work and updates may fail.'**
  String get upRootBad;

  /// No description provided for @upBootloader.
  ///
  /// In en, this message translates to:
  /// **'Bootloader'**
  String get upBootloader;

  /// No description provided for @upBootloaderOk.
  ///
  /// In en, this message translates to:
  /// **'Locked (as shipped)'**
  String get upBootloaderOk;

  /// No description provided for @upBootloaderBad.
  ///
  /// In en, this message translates to:
  /// **'Unlocked: unofficial software can be installed. Ask why.'**
  String get upBootloaderBad;

  /// No description provided for @upVerifiedBoot.
  ///
  /// In en, this message translates to:
  /// **'Verified boot'**
  String get upVerifiedBoot;

  /// No description provided for @upVerifiedBootOk.
  ///
  /// In en, this message translates to:
  /// **'Green: the software is the maker\'s own'**
  String get upVerifiedBootOk;

  /// No description provided for @upVerifiedBootBad.
  ///
  /// In en, this message translates to:
  /// **'{state}: the software isn\'t fully the maker\'s own'**
  String upVerifiedBootBad(String state);

  /// No description provided for @upKnoxOk.
  ///
  /// In en, this message translates to:
  /// **'Intact (0x0)'**
  String get upKnoxOk;

  /// No description provided for @upKnoxBad.
  ///
  /// In en, this message translates to:
  /// **'Void (0x1): unofficial software was installed at some point. Samsung Pay and Secure Folder won\'t work.'**
  String get upKnoxBad;

  /// No description provided for @upHealthOk.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get upHealthOk;

  /// No description provided for @upHealthBad.
  ///
  /// In en, this message translates to:
  /// **'Android reports a battery fault'**
  String get upHealthBad;

  /// No description provided for @upCapacity.
  ///
  /// In en, this message translates to:
  /// **'About {pct}% of the original capacity'**
  String upCapacity(int pct);

  /// No description provided for @upTests.
  ///
  /// In en, this message translates to:
  /// **'Hardware tests'**
  String get upTests;

  /// No description provided for @upCertificate.
  ///
  /// In en, this message translates to:
  /// **'Create report (PDF)'**
  String get upCertificate;

  /// No description provided for @upCertTitle.
  ///
  /// In en, this message translates to:
  /// **'Used phone report'**
  String get upCertTitle;

  /// No description provided for @upCertNote.
  ///
  /// In en, this message translates to:
  /// **'This report was generated on the device by SystemX and reflects its condition at the time shown. Results are based on information reported by the phone\'s software and on tests performed by the user. SystemX cannot detect every fault or verify ownership, network lock, IMEI blacklist status, water damage, internal repairs or replaced parts, and accepts no responsibility for purchase decisions.'**
  String get upCertNote;

  /// No description provided for @copyAll.
  ///
  /// In en, this message translates to:
  /// **'Copy all specs'**
  String get copyAll;

  /// No description provided for @copiedAll.
  ///
  /// In en, this message translates to:
  /// **'All specs copied'**
  String get copiedAll;

  /// No description provided for @upDisclaimerTitle.
  ///
  /// In en, this message translates to:
  /// **'About this assessment'**
  String get upDisclaimerTitle;

  /// No description provided for @upDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Results are based on information reported by the phone\'s software and on the tests you perform. SystemX cannot detect every fault or verify ownership, network lock, IMEI blacklist status, water damage, internal repairs or replaced parts. Use it together with a physical inspection. SystemX is not responsible for purchase decisions.'**
  String get upDisclaimer;

  /// No description provided for @upStepDevice.
  ///
  /// In en, this message translates to:
  /// **'Device checks'**
  String get upStepDevice;

  /// No description provided for @upStepHardware.
  ///
  /// In en, this message translates to:
  /// **'Hardware checkup'**
  String get upStepHardware;

  /// No description provided for @upStepChecklist.
  ///
  /// In en, this message translates to:
  /// **'Buyer\'s checklist'**
  String get upStepChecklist;

  /// No description provided for @upChecksPassed.
  ///
  /// In en, this message translates to:
  /// **'{passed} of {total} checks passed'**
  String upChecksPassed(int passed, int total);

  /// No description provided for @upAllClear.
  ///
  /// In en, this message translates to:
  /// **'All clear'**
  String get upAllClear;

  /// No description provided for @upIssues.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 issue} other{{count} issues}}'**
  String upIssues(int count);

  /// No description provided for @upToReview.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 to review} other{{count} to review}}'**
  String upToReview(int count);

  /// No description provided for @upNotRun.
  ///
  /// In en, this message translates to:
  /// **'Not run yet'**
  String get upNotRun;

  /// No description provided for @upHardwareDoneAt.
  ///
  /// In en, this message translates to:
  /// **'Completed at {time}, {passed} of {total} passed'**
  String upHardwareDoneAt(String time, int passed, int total);

  /// No description provided for @upIdentityTitle.
  ///
  /// In en, this message translates to:
  /// **'Device identity'**
  String get upIdentityTitle;

  /// No description provided for @upIdentityBody.
  ///
  /// In en, this message translates to:
  /// **'Compare these details with the listing and the box. They are read from the phone itself.'**
  String get upIdentityBody;

  /// No description provided for @upChecklistTitle.
  ///
  /// In en, this message translates to:
  /// **'Buyer\'s checklist'**
  String get upChecklistTitle;

  /// No description provided for @upChecklistBody.
  ///
  /// In en, this message translates to:
  /// **'Confirm these points in person before you pay. Ticked items are included in the report.'**
  String get upChecklistBody;

  /// No description provided for @upChecklistProgress.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} confirmed'**
  String upChecklistProgress(int done, int total);

  /// No description provided for @bcImei.
  ///
  /// In en, this message translates to:
  /// **'IMEI matches the box'**
  String get bcImei;

  /// No description provided for @bcImeiBody.
  ///
  /// In en, this message translates to:
  /// **'Dial *#06# and compare the number with the box and the receipt.'**
  String get bcImeiBody;

  /// No description provided for @bcAccounts.
  ///
  /// In en, this message translates to:
  /// **'Seller\'s accounts removed'**
  String get bcAccounts;

  /// No description provided for @bcAccountsBody.
  ///
  /// In en, this message translates to:
  /// **'Google and Samsung accounts are signed out and Find My Device is turned off; otherwise the phone may lock after a reset.'**
  String get bcAccountsBody;

  /// No description provided for @bcBody.
  ///
  /// In en, this message translates to:
  /// **'No physical damage'**
  String get bcBody;

  /// No description provided for @bcBodyBody.
  ///
  /// In en, this message translates to:
  /// **'Inspect the frame, screen, back glass, camera lenses, buttons, ports and SIM tray for cracks, dents or signs of opening.'**
  String get bcBodyBody;

  /// No description provided for @bcSim.
  ///
  /// In en, this message translates to:
  /// **'Works with your SIM'**
  String get bcSim;

  /// No description provided for @bcSimBody.
  ///
  /// In en, this message translates to:
  /// **'Insert your SIM card, make a short call and check that mobile data connects.'**
  String get bcSimBody;

  /// No description provided for @bcCharger.
  ///
  /// In en, this message translates to:
  /// **'Charges with your charger'**
  String get bcCharger;

  /// No description provided for @bcChargerBody.
  ///
  /// In en, this message translates to:
  /// **'Connect your own charger and cable; the phone should show it is charging within a few seconds.'**
  String get bcChargerBody;

  /// No description provided for @bcPaperwork.
  ///
  /// In en, this message translates to:
  /// **'Box and receipt provided'**
  String get bcPaperwork;

  /// No description provided for @bcPaperworkBody.
  ///
  /// In en, this message translates to:
  /// **'The original box and receipt help show the phone is legitimately owned and may be needed for warranty repairs.'**
  String get bcPaperworkBody;

  /// No description provided for @bcReset.
  ///
  /// In en, this message translates to:
  /// **'Factory reset after purchase'**
  String get bcReset;

  /// No description provided for @bcResetBody.
  ///
  /// In en, this message translates to:
  /// **'After paying, reset the phone yourself so that no previous data or accounts remain.'**
  String get bcResetBody;

  /// No description provided for @bcActionImei.
  ///
  /// In en, this message translates to:
  /// **'Show IMEI'**
  String get bcActionImei;

  /// No description provided for @bcActionAccounts.
  ///
  /// In en, this message translates to:
  /// **'Open accounts'**
  String get bcActionAccounts;

  /// No description provided for @upCertChecklist.
  ///
  /// In en, this message translates to:
  /// **'Buyer\'s checklist'**
  String get upCertChecklist;

  /// No description provided for @upCertConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Confirmed by buyer'**
  String get upCertConfirmed;

  /// No description provided for @upCertNotConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Not confirmed'**
  String get upCertNotConfirmed;

  /// No description provided for @csSummary.
  ///
  /// In en, this message translates to:
  /// **'Last 30 days'**
  String get csSummary;

  /// No description provided for @csCharges.
  ///
  /// In en, this message translates to:
  /// **'Charges'**
  String get csCharges;

  /// No description provided for @csAvgTime.
  ///
  /// In en, this message translates to:
  /// **'Average duration'**
  String get csAvgTime;

  /// No description provided for @csAvgAdded.
  ///
  /// In en, this message translates to:
  /// **'Average charge added'**
  String get csAvgAdded;

  /// No description provided for @csAvgSpeed.
  ///
  /// In en, this message translates to:
  /// **'Average charging speed'**
  String get csAvgSpeed;

  /// No description provided for @csHottest.
  ///
  /// In en, this message translates to:
  /// **'Highest temperature'**
  String get csHottest;

  /// No description provided for @csInsights.
  ///
  /// In en, this message translates to:
  /// **'Charging habits'**
  String get csInsights;

  /// No description provided for @csInsightToFull.
  ///
  /// In en, this message translates to:
  /// **'Most charges go to 100%'**
  String get csInsightToFull;

  /// No description provided for @csInsightToFullBody.
  ///
  /// In en, this message translates to:
  /// **'Keeping the battery at full charge speeds up wear. Stopping around 80–85% helps it last longer; the charge alarm can remind you.'**
  String get csInsightToFullBody;

  /// No description provided for @csInsightDeep.
  ///
  /// In en, this message translates to:
  /// **'Often charged from below 15%'**
  String get csInsightDeep;

  /// No description provided for @csInsightDeepBody.
  ///
  /// In en, this message translates to:
  /// **'Deep discharges are harder on the battery. Plugging in earlier, around 20–30%, is gentler.'**
  String get csInsightDeepBody;

  /// No description provided for @csInsightHot.
  ///
  /// In en, this message translates to:
  /// **'The battery got hot while charging'**
  String get csInsightHot;

  /// No description provided for @csInsightOvernight.
  ///
  /// In en, this message translates to:
  /// **'Frequent overnight charging'**
  String get csInsightOvernight;

  /// No description provided for @csInsightOvernightBody.
  ///
  /// In en, this message translates to:
  /// **'Long overnight charges keep the battery full for hours. If your phone has a battery protection or adaptive charging setting, turn it on.'**
  String get csInsightOvernightBody;

  /// No description provided for @csInsightGood.
  ///
  /// In en, this message translates to:
  /// **'Your charging habits look battery-friendly'**
  String get csInsightGood;

  /// No description provided for @csInsightGoodBody.
  ///
  /// In en, this message translates to:
  /// **'No long full charges, deep discharges or heat in the last 30 days.'**
  String get csInsightGoodBody;

  /// No description provided for @csSetAlarm.
  ///
  /// In en, this message translates to:
  /// **'Set charge alarm'**
  String get csSetAlarm;

  /// No description provided for @csChart.
  ///
  /// In en, this message translates to:
  /// **'Charge added per charge'**
  String get csChart;

  /// No description provided for @csChartLegend.
  ///
  /// In en, this message translates to:
  /// **'Tap a bar to see that charge. Amber: battery reached 42 °C; red: 45 °C or more.'**
  String get csChartLegend;

  /// No description provided for @csToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get csToday;

  /// No description provided for @csYesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get csYesterday;

  /// No description provided for @csSpeed.
  ///
  /// In en, this message translates to:
  /// **'Speed'**
  String get csSpeed;

  /// No description provided for @csPeak.
  ///
  /// In en, this message translates to:
  /// **'Peak'**
  String get csPeak;

  /// No description provided for @csMaxTemp.
  ///
  /// In en, this message translates to:
  /// **'Max temp'**
  String get csMaxTemp;

  /// No description provided for @csMeasured.
  ///
  /// In en, this message translates to:
  /// **'Measured capacity {mah} mAh'**
  String csMeasured(String mah);

  /// No description provided for @csNow.
  ///
  /// In en, this message translates to:
  /// **'now'**
  String get csNow;

  /// No description provided for @csEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No charges recorded yet'**
  String get csEmptyTitle;

  /// No description provided for @csEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Charges are recorded while SystemX\'s background features are on. Plug in your phone, and each charge will appear here with its speed and temperature.'**
  String get csEmptyBody;

  /// No description provided for @csToFull.
  ///
  /// In en, this message translates to:
  /// **'Full charges'**
  String get csToFull;

  /// No description provided for @gpsPermissionTitle.
  ///
  /// In en, this message translates to:
  /// **'Location permission needed'**
  String get gpsPermissionTitle;

  /// No description provided for @gpsNeedsPermission.
  ///
  /// In en, this message translates to:
  /// **'The GPS test needs precise location to listen to satellites. SystemX doesn\'t record or store your location.'**
  String get gpsNeedsPermission;

  /// No description provided for @gpsLocationOffTitle.
  ///
  /// In en, this message translates to:
  /// **'Location is turned off'**
  String get gpsLocationOffTitle;

  /// No description provided for @gpsNeedsLocation.
  ///
  /// In en, this message translates to:
  /// **'Turn on Location, then come back. The test starts again on its own.'**
  String get gpsNeedsLocation;

  /// No description provided for @gpsTurnOn.
  ///
  /// In en, this message translates to:
  /// **'Turn on Location'**
  String get gpsTurnOn;

  /// No description provided for @onbWelcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome to SystemX'**
  String get onbWelcomeTitle;

  /// No description provided for @onbWelcomeBody.
  ///
  /// In en, this message translates to:
  /// **'Choose your language and appearance. You can change both any time in Settings.'**
  String get onbWelcomeBody;

  /// No description provided for @onbLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get onbLanguage;

  /// No description provided for @onbAppearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get onbAppearance;

  /// No description provided for @onbUsedTitle.
  ///
  /// In en, this message translates to:
  /// **'Buy a used phone with confidence'**
  String get onbUsedTitle;

  /// No description provided for @onbUsedBody.
  ///
  /// In en, this message translates to:
  /// **'Check any second-hand phone before you pay: hardware, battery health and signs of modification, with a report you can share. Know exactly what you\'re buying.'**
  String get onbUsedBody;

  /// No description provided for @onbAlertsTitle.
  ///
  /// In en, this message translates to:
  /// **'Stay ahead of your battery'**
  String get onbAlertsTitle;

  /// No description provided for @onbAlertsBody.
  ///
  /// In en, this message translates to:
  /// **'Get alerts for charge limits, heat and low battery, and keep live stats in your notification bar. Both are optional.'**
  String get onbAlertsBody;

  /// No description provided for @onbChargeAlarm.
  ///
  /// In en, this message translates to:
  /// **'Charge alarm at 80%'**
  String get onbChargeAlarm;

  /// No description provided for @onbLiveStatus.
  ///
  /// In en, this message translates to:
  /// **'Live status in the notification bar'**
  String get onbLiveStatus;

  /// No description provided for @onbArtCharged.
  ///
  /// In en, this message translates to:
  /// **'Charged to 80%. Unplug to protect your battery.'**
  String get onbArtCharged;

  /// No description provided for @onbArtWarm.
  ///
  /// In en, this message translates to:
  /// **'Phone is warm (42 °C). Close heavy apps for a while.'**
  String get onbArtWarm;

  /// No description provided for @bhEstimatedCapacity.
  ///
  /// In en, this message translates to:
  /// **'Estimated capacity'**
  String get bhEstimatedCapacity;

  /// No description provided for @bhRange.
  ///
  /// In en, this message translates to:
  /// **'Measured between {min} and {max} mAh'**
  String bhRange(String min, String max);

  /// No description provided for @bhGood.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get bhGood;

  /// No description provided for @bhFair.
  ///
  /// In en, this message translates to:
  /// **'Fair'**
  String get bhFair;

  /// No description provided for @bhPoor.
  ///
  /// In en, this message translates to:
  /// **'Worn'**
  String get bhPoor;

  /// No description provided for @bhInsufficient.
  ///
  /// In en, this message translates to:
  /// **'Not enough data yet'**
  String get bhInsufficient;

  /// No description provided for @bhConfHigh.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get bhConfHigh;

  /// No description provided for @bhConfMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get bhConfMedium;

  /// No description provided for @bhConfLow.
  ///
  /// In en, this message translates to:
  /// **'Low (measurements vary)'**
  String get bhConfLow;

  /// No description provided for @bhCollectingCharges.
  ///
  /// In en, this message translates to:
  /// **'Collecting: {count} of {needed} charges'**
  String bhCollectingCharges(int count, int needed);

  /// No description provided for @bhDesignCapacity.
  ///
  /// In en, this message translates to:
  /// **'Original (design) capacity'**
  String get bhDesignCapacity;

  /// No description provided for @bhOfOriginal.
  ///
  /// In en, this message translates to:
  /// **'Capacity vs original'**
  String get bhOfOriginal;

  /// No description provided for @bhOver100.
  ///
  /// In en, this message translates to:
  /// **'Health is shown as 100% at most. The measured capacity can read slightly above the original rating because of normal measurement variation; it means the battery is close to new.'**
  String get bhOver100;

  /// No description provided for @bhConfidence.
  ///
  /// In en, this message translates to:
  /// **'Confidence'**
  String get bhConfidence;

  /// No description provided for @bhTrendSub.
  ///
  /// In en, this message translates to:
  /// **'Each dot is one measured charge. The dashed line is the original capacity.'**
  String get bhTrendSub;

  /// No description provided for @bhDesignLine.
  ///
  /// In en, this message translates to:
  /// **'Original'**
  String get bhDesignLine;

  /// No description provided for @bhAndroidHealth.
  ///
  /// In en, this message translates to:
  /// **'Health reported by Android'**
  String get bhAndroidHealth;

  /// No description provided for @bhAndroidHealthHint.
  ///
  /// In en, this message translates to:
  /// **'A basic status from the battery (Good, Overheat, Dead…), not a percentage'**
  String get bhAndroidHealthHint;

  /// No description provided for @bhCyclesCounted.
  ///
  /// In en, this message translates to:
  /// **'Cycles counted by SystemX'**
  String get bhCyclesCounted;

  /// No description provided for @bhCyclesCountedHint.
  ///
  /// In en, this message translates to:
  /// **'Full charges added up since {date}. This is not the battery\'s lifetime count, which this phone doesn\'t report.'**
  String bhCyclesCountedHint(String date);

  /// No description provided for @csHourShort.
  ///
  /// In en, this message translates to:
  /// **'h'**
  String get csHourShort;

  /// No description provided for @csMinShort.
  ///
  /// In en, this message translates to:
  /// **'min'**
  String get csMinShort;

  /// No description provided for @csPerHourLong.
  ///
  /// In en, this message translates to:
  /// **'{pct}% per hour'**
  String csPerHourLong(int pct);

  /// No description provided for @csOfCount.
  ///
  /// In en, this message translates to:
  /// **'{count} of {total}'**
  String csOfCount(int count, int total);

  /// No description provided for @csBasedOnValid.
  ///
  /// In en, this message translates to:
  /// **'Based on {count, plural, =1{1 charge} other{{count} charges}} of {minutes} minutes or longer.'**
  String csBasedOnValid(int count, int minutes);

  /// No description provided for @csExcluded.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 shorter connection isn\'t counted.} other{{count} shorter connections aren\'t counted.}}'**
  String csExcluded(int count);

  /// No description provided for @csSpeedDefinition.
  ///
  /// In en, this message translates to:
  /// **'Charging speed is the total charge added divided by the total charging time.'**
  String get csSpeedDefinition;

  /// No description provided for @csInsightHotBody.
  ///
  /// In en, this message translates to:
  /// **'It reached {temp} during {count, plural, =1{1 charge} other{{count} charges}}. Stop heavy use while charging, remove the case, and keep the phone out of the sun. If it keeps happening, try another charger.'**
  String csInsightHotBody(String temp, int count);

  /// No description provided for @csInsightWarm.
  ///
  /// In en, this message translates to:
  /// **'Some charges ran warm'**
  String get csInsightWarm;

  /// No description provided for @csInsightWarmBody.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 charge reached 42 °C or more (highest {temp}).} other{{count} charges reached 42 °C or more (highest {temp}).}} A brief warm peak is normal with fast charging; charging without a case helps.'**
  String csInsightWarmBody(int count, String temp);

  /// No description provided for @csTempSource.
  ///
  /// In en, this message translates to:
  /// **'Temperatures are the battery sensor\'s highest reading during each charge.'**
  String get csTempSource;

  /// No description provided for @csChartSub.
  ///
  /// In en, this message translates to:
  /// **'Percent of battery gained in the last {count} charges'**
  String csChartSub(int count);

  /// No description provided for @csShort.
  ///
  /// In en, this message translates to:
  /// **'Short connection ({from}% → {to}%), too short to measure. Not counted in the summary.'**
  String csShort(int from, int to);

  /// No description provided for @csAddedLabel.
  ///
  /// In en, this message translates to:
  /// **'Added'**
  String get csAddedLabel;

  /// No description provided for @csAvgCurrent.
  ///
  /// In en, this message translates to:
  /// **'Average current'**
  String get csAvgCurrent;

  /// No description provided for @statusBarShowsNote.
  ///
  /// In en, this message translates to:
  /// **'The value next to the clock. The notification always shows all values.'**
  String get statusBarShowsNote;

  /// No description provided for @bhLowConfidence.
  ///
  /// In en, this message translates to:
  /// **'low confidence'**
  String get bhLowConfidence;

  /// No description provided for @nBluetoothOn.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth is on and responding'**
  String get nBluetoothOn;

  /// No description provided for @bhAtOriginal.
  ///
  /// In en, this message translates to:
  /// **'At or above original'**
  String get bhAtOriginal;

  /// No description provided for @bhEstimatedPct.
  ///
  /// In en, this message translates to:
  /// **'{pct}% (estimated)'**
  String bhEstimatedPct(int pct);

  /// No description provided for @stmTitle.
  ///
  /// In en, this message translates to:
  /// **'Screen time'**
  String get stmTitle;

  /// No description provided for @stmEntryBody.
  ///
  /// In en, this message translates to:
  /// **'Daily screen time, and time and battery by app'**
  String get stmEntryBody;

  /// No description provided for @stmHm.
  ///
  /// In en, this message translates to:
  /// **'{h} h {m} min'**
  String stmHm(int h, int m);

  /// No description provided for @stmH.
  ///
  /// In en, this message translates to:
  /// **'{h} h'**
  String stmH(int h);

  /// No description provided for @stmM.
  ///
  /// In en, this message translates to:
  /// **'{m} min'**
  String stmM(int m);

  /// No description provided for @stmUnderMin.
  ///
  /// In en, this message translates to:
  /// **'< 1 min'**
  String get stmUnderMin;

  /// No description provided for @stmScreenBattery.
  ///
  /// In en, this message translates to:
  /// **'Battery used with screen on'**
  String get stmScreenBattery;

  /// No description provided for @stmWeek.
  ///
  /// In en, this message translates to:
  /// **'Last 7 days'**
  String get stmWeek;

  /// No description provided for @stmAverage.
  ///
  /// In en, this message translates to:
  /// **'Daily average {time}'**
  String stmAverage(String time);

  /// No description provided for @stmApps.
  ///
  /// In en, this message translates to:
  /// **'Apps used'**
  String get stmApps;

  /// No description provided for @stmOpens.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Not opened} =1{Opened once} other{Opened {count} times}}'**
  String stmOpens(int count);

  /// No description provided for @stmAppBattery.
  ///
  /// In en, this message translates to:
  /// **'≈{pct}% battery'**
  String stmAppBattery(String pct);

  /// No description provided for @stmShowAll.
  ///
  /// In en, this message translates to:
  /// **'Show all ({count})'**
  String stmShowAll(int count);

  /// No description provided for @stmShowLess.
  ///
  /// In en, this message translates to:
  /// **'Show less'**
  String get stmShowLess;

  /// No description provided for @stmNoUse.
  ///
  /// In en, this message translates to:
  /// **'No screen time recorded for this day.'**
  String get stmNoUse;

  /// No description provided for @stmAccessTitle.
  ///
  /// In en, this message translates to:
  /// **'Allow usage access'**
  String get stmAccessTitle;

  /// No description provided for @stmAccessBody.
  ///
  /// In en, this message translates to:
  /// **'Screen time is read from Android\'s usage records, which need Usage access. The data stays on this phone.'**
  String get stmAccessBody;

  /// No description provided for @stmBatteryNote.
  ///
  /// In en, this message translates to:
  /// **'Battery per app is an estimate. SystemX splits each battery drop it measures between the apps on screen at the time; background use isn\'t included. Android doesn\'t share exact per-app battery figures with apps.'**
  String get stmBatteryNote;

  /// No description provided for @stmNoBattery.
  ///
  /// In en, this message translates to:
  /// **'Battery estimates need SystemX\'s battery history. Turn on live status or any battery alert to start recording it.'**
  String get stmNoBattery;

  /// No description provided for @stmTimeNote.
  ///
  /// In en, this message translates to:
  /// **'Times come from Android\'s usage records. The home screen and lock screen count toward screen time but aren\'t listed as apps.'**
  String get stmTimeNote;

  /// No description provided for @stmUnlocksLabel.
  ///
  /// In en, this message translates to:
  /// **'Unlocks'**
  String get stmUnlocksLabel;

  /// No description provided for @featureCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 feature} other{{count} features}}'**
  String featureCount(int count);

  /// No description provided for @builtOn.
  ///
  /// In en, this message translates to:
  /// **'Built {date}'**
  String builtOn(String date);

  /// No description provided for @reportNoScore.
  ///
  /// In en, this message translates to:
  /// **'No test was completed'**
  String get reportNoScore;

  /// No description provided for @durDhm.
  ///
  /// In en, this message translates to:
  /// **'{d} d {h} h {m} min'**
  String durDhm(int d, int h, int m);

  /// No description provided for @specManufactured.
  ///
  /// In en, this message translates to:
  /// **'Manufactured date'**
  String get specManufactured;

  /// No description provided for @manufacturedHint.
  ///
  /// In en, this message translates to:
  /// **'Factory calibration date recorded on the phone'**
  String get manufacturedHint;

  /// No description provided for @specDeviceAge.
  ///
  /// In en, this message translates to:
  /// **'Device age'**
  String get specDeviceAge;

  /// No description provided for @ageYears.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 year} other{{count} years}}'**
  String ageYears(int count);

  /// No description provided for @ageMonths.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 month} other{{count} months}}'**
  String ageMonths(int count);

  /// No description provided for @ageDays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day} other{{count} days}}'**
  String ageDays(int count);

  /// No description provided for @specProductCode.
  ///
  /// In en, this message translates to:
  /// **'Product code'**
  String get specProductCode;

  /// No description provided for @specSalesCarrier.
  ///
  /// In en, this message translates to:
  /// **'Carrier'**
  String get specSalesCarrier;

  /// No description provided for @cscOpen.
  ///
  /// In en, this message translates to:
  /// **'Unlocked (open market)'**
  String get cscOpen;

  /// No description provided for @specPhoneType.
  ///
  /// In en, this message translates to:
  /// **'Phone type'**
  String get specPhoneType;

  /// No description provided for @specEsim.
  ///
  /// In en, this message translates to:
  /// **'eSIM'**
  String get specEsim;

  /// No description provided for @stmAppBatteryLow.
  ///
  /// In en, this message translates to:
  /// **'< 1% battery'**
  String get stmAppBatteryLow;

  /// No description provided for @duTitle.
  ///
  /// In en, this message translates to:
  /// **'Data usage'**
  String get duTitle;

  /// No description provided for @duEntryBody.
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi and mobile data used by each app'**
  String get duEntryBody;

  /// No description provided for @duApps.
  ///
  /// In en, this message translates to:
  /// **'Apps using data'**
  String get duApps;

  /// No description provided for @duDownUp.
  ///
  /// In en, this message translates to:
  /// **'↓ {down}    ↑ {up}'**
  String duDownUp(String down, String up);

  /// No description provided for @duSystem.
  ///
  /// In en, this message translates to:
  /// **'Android system'**
  String get duSystem;

  /// No description provided for @duRemoved.
  ///
  /// In en, this message translates to:
  /// **'Removed apps'**
  String get duRemoved;

  /// No description provided for @duTethering.
  ///
  /// In en, this message translates to:
  /// **'Hotspot and tethering'**
  String get duTethering;

  /// No description provided for @duOther.
  ///
  /// In en, this message translates to:
  /// **'Other apps'**
  String get duOther;

  /// No description provided for @duNone.
  ///
  /// In en, this message translates to:
  /// **'No data used on this network on this day.'**
  String get duNone;

  /// No description provided for @duAccessBody.
  ///
  /// In en, this message translates to:
  /// **'Data usage is read from Android\'s own network statistics, which need Usage access. Nothing leaves this phone.'**
  String get duAccessBody;

  /// No description provided for @duNote.
  ///
  /// In en, this message translates to:
  /// **'Figures come from Android\'s network statistics, the same source as the phone\'s own data usage screen. Your operator may count slightly differently.'**
  String get duNote;

  /// No description provided for @navTools.
  ///
  /// In en, this message translates to:
  /// **'Tools'**
  String get navTools;

  /// No description provided for @tsMonitor.
  ///
  /// In en, this message translates to:
  /// **'Live monitoring'**
  String get tsMonitor;

  /// No description provided for @tsLiveStatus.
  ///
  /// In en, this message translates to:
  /// **'Alerts & Live status'**
  String get tsLiveStatus;

  /// No description provided for @tsCheck.
  ///
  /// In en, this message translates to:
  /// **'Phone check'**
  String get tsCheck;

  /// No description provided for @tsUsage.
  ///
  /// In en, this message translates to:
  /// **'Usage and battery'**
  String get tsUsage;

  /// No description provided for @tsNetwork.
  ///
  /// In en, this message translates to:
  /// **'Network'**
  String get tsNetwork;

  /// No description provided for @tsMeasure.
  ///
  /// In en, this message translates to:
  /// **'Measurement tools'**
  String get tsMeasure;

  /// No description provided for @liveShows.
  ///
  /// In en, this message translates to:
  /// **'Values in the notification'**
  String get liveShows;

  /// No description provided for @liveShowsNote.
  ///
  /// In en, this message translates to:
  /// **'The first four also show when the notification is collapsed. At least one stays on.'**
  String get liveShowsNote;

  /// No description provided for @liPower.
  ///
  /// In en, this message translates to:
  /// **'Power (W)'**
  String get liPower;

  /// No description provided for @liRam.
  ///
  /// In en, this message translates to:
  /// **'RAM in use'**
  String get liRam;

  /// No description provided for @fmTitle.
  ///
  /// In en, this message translates to:
  /// **'Floating monitor'**
  String get fmTitle;

  /// No description provided for @fmBody.
  ///
  /// In en, this message translates to:
  /// **'A small box over other apps with the values you choose. Drag it anywhere on the screen.'**
  String get fmBody;

  /// No description provided for @fmShow.
  ///
  /// In en, this message translates to:
  /// **'Show over other apps'**
  String get fmShow;

  /// No description provided for @fmItems.
  ///
  /// In en, this message translates to:
  /// **'Values to show'**
  String get fmItems;

  /// No description provided for @fmOpacity.
  ///
  /// In en, this message translates to:
  /// **'Background opacity'**
  String get fmOpacity;

  /// No description provided for @fmOpacityValue.
  ///
  /// In en, this message translates to:
  /// **'{percent}%'**
  String fmOpacityValue(int percent);

  /// No description provided for @fmDark.
  ///
  /// In en, this message translates to:
  /// **'Dark box'**
  String get fmDark;

  /// No description provided for @fmFpsNote.
  ///
  /// In en, this message translates to:
  /// **'FPS is how many frames the screen draws each second. Android doesn\'t let apps read another app\'s own frame rate, so a game can run slower than the number shown.'**
  String get fmFpsNote;

  /// No description provided for @fmNotifNote.
  ///
  /// In en, this message translates to:
  /// **'While the box shows, the live status notification stays in the notification panel: Android requires it for apps that keep running.'**
  String get fmNotifNote;

  /// No description provided for @fmFps.
  ///
  /// In en, this message translates to:
  /// **'FPS'**
  String get fmFps;

  /// No description provided for @fmRamFree.
  ///
  /// In en, this message translates to:
  /// **'Free RAM'**
  String get fmRamFree;

  /// No description provided for @fmCurrent.
  ///
  /// In en, this message translates to:
  /// **'Battery current'**
  String get fmCurrent;

  /// No description provided for @permOverlayTitle.
  ///
  /// In en, this message translates to:
  /// **'Allow display over other apps'**
  String get permOverlayTitle;

  /// No description provided for @permOverlayReason.
  ///
  /// In en, this message translates to:
  /// **'The floating monitor needs Android\'s \"Display over other apps\" setting. SystemX only draws its small box; it can\'t see or read other apps\' screens.'**
  String get permOverlayReason;

  /// No description provided for @mtLevel.
  ///
  /// In en, this message translates to:
  /// **'Bubble level'**
  String get mtLevel;

  /// No description provided for @mtLevelHint.
  ///
  /// In en, this message translates to:
  /// **'Lay the phone on the surface. Centered and green means level.'**
  String get mtLevelHint;

  /// No description provided for @mtLevelOk.
  ///
  /// In en, this message translates to:
  /// **'Level'**
  String get mtLevelOk;

  /// No description provided for @mtCompass.
  ///
  /// In en, this message translates to:
  /// **'Compass'**
  String get mtCompass;

  /// No description provided for @mtCompassHint.
  ///
  /// In en, this message translates to:
  /// **'Hold the phone flat, away from magnets and metal. Shows magnetic north.'**
  String get mtCompassHint;

  /// No description provided for @mtCompassCalibrate.
  ///
  /// In en, this message translates to:
  /// **'If the heading jumps, move the phone in a figure 8 a few times.'**
  String get mtCompassCalibrate;

  /// No description provided for @mtSound.
  ///
  /// In en, this message translates to:
  /// **'Sound meter'**
  String get mtSound;

  /// No description provided for @mtSoundHint.
  ///
  /// In en, this message translates to:
  /// **'Approximate level from the microphone. Phone microphones aren\'t calibrated, so treat it as a guide, not a measurement.'**
  String get mtSoundHint;

  /// No description provided for @mtSoundMax.
  ///
  /// In en, this message translates to:
  /// **'Highest {db} dB'**
  String mtSoundMax(int db);

  /// No description provided for @mtSoundAvg.
  ///
  /// In en, this message translates to:
  /// **'Average {db} dB'**
  String mtSoundAvg(int db);

  /// No description provided for @mtReset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get mtReset;

  /// No description provided for @mtLight.
  ///
  /// In en, this message translates to:
  /// **'Light meter'**
  String get mtLight;

  /// No description provided for @mtLightHint.
  ///
  /// In en, this message translates to:
  /// **'The light sensor is near the top of the screen; point that edge at the light.'**
  String get mtLightHint;

  /// No description provided for @mtMagnet.
  ///
  /// In en, this message translates to:
  /// **'Magnetic field'**
  String get mtMagnet;

  /// No description provided for @mtMagnetHint.
  ///
  /// In en, this message translates to:
  /// **'Earth\'s field reads about 25 to 65 µT. Much higher means a magnet or metal is close; move the top of the phone over it to find it.'**
  String get mtMagnetHint;

  /// No description provided for @mtMagnetHigh.
  ///
  /// In en, this message translates to:
  /// **'Magnet or metal nearby'**
  String get mtMagnetHigh;

  /// No description provided for @mtMagnetNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal (Earth\'s field)'**
  String get mtMagnetNormal;

  /// No description provided for @mtNoSensor.
  ///
  /// In en, this message translates to:
  /// **'This phone doesn\'t have the sensor this tool needs.'**
  String get mtNoSensor;

  /// No description provided for @mtNoMic.
  ///
  /// In en, this message translates to:
  /// **'The sound meter needs the microphone. Allow it to start.'**
  String get mtNoMic;

  /// No description provided for @mtStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get mtStart;

  /// No description provided for @lightDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get lightDark;

  /// No description provided for @lightDim.
  ///
  /// In en, this message translates to:
  /// **'Dim'**
  String get lightDim;

  /// No description provided for @lightIndoor.
  ///
  /// In en, this message translates to:
  /// **'Indoor light'**
  String get lightIndoor;

  /// No description provided for @lightBright.
  ///
  /// In en, this message translates to:
  /// **'Bright'**
  String get lightBright;

  /// No description provided for @lightSun.
  ///
  /// In en, this message translates to:
  /// **'Direct sunlight'**
  String get lightSun;

  /// No description provided for @soundQuiet.
  ///
  /// In en, this message translates to:
  /// **'Quiet'**
  String get soundQuiet;

  /// No description provided for @soundModerate.
  ///
  /// In en, this message translates to:
  /// **'Conversation'**
  String get soundModerate;

  /// No description provided for @soundLoud.
  ///
  /// In en, this message translates to:
  /// **'Loud'**
  String get soundLoud;

  /// No description provided for @soundVeryLoud.
  ///
  /// In en, this message translates to:
  /// **'Very loud'**
  String get soundVeryLoud;

  /// No description provided for @ipTitle.
  ///
  /// In en, this message translates to:
  /// **'IP lookup'**
  String get ipTitle;

  /// No description provided for @ipPublic.
  ///
  /// In en, this message translates to:
  /// **'Public IP address'**
  String get ipPublic;

  /// No description provided for @ipLookUp.
  ///
  /// In en, this message translates to:
  /// **'Look up'**
  String get ipLookUp;

  /// No description provided for @ipAgain.
  ///
  /// In en, this message translates to:
  /// **'Look up again'**
  String get ipAgain;

  /// No description provided for @ipIsp.
  ///
  /// In en, this message translates to:
  /// **'Internet provider'**
  String get ipIsp;

  /// No description provided for @ipLocal.
  ///
  /// In en, this message translates to:
  /// **'This phone on the network'**
  String get ipLocal;

  /// No description provided for @ipFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t reach the lookup service. Check the internet connection and try again.'**
  String get ipFailed;

  /// No description provided for @ipRateLimited.
  ///
  /// In en, this message translates to:
  /// **'The lookup service is busy right now. Try again in a few minutes.'**
  String get ipRateLimited;

  /// No description provided for @ipNote.
  ///
  /// In en, this message translates to:
  /// **'Look up asks a lookup service where your public IP address is registered: {host}, trying the next only if one doesn\'t answer. That service sees your IP address, as every website you visit does; SystemX sends nothing else and connects nowhere until you tap. The location is the internet provider\'s, not your exact position.'**
  String ipNote(String host);

  /// No description provided for @wgTitle.
  ///
  /// In en, this message translates to:
  /// **'Widgets and shortcuts'**
  String get wgTitle;

  /// No description provided for @wgBody.
  ///
  /// In en, this message translates to:
  /// **'See battery and temperature, or jump straight to a tool, without opening the app first.'**
  String get wgBody;

  /// No description provided for @wgSmall.
  ///
  /// In en, this message translates to:
  /// **'Battery widget'**
  String get wgSmall;

  /// No description provided for @wgSmallBody.
  ///
  /// In en, this message translates to:
  /// **'Battery level and temperature, 1 × 1.'**
  String get wgSmallBody;

  /// No description provided for @wgMedium.
  ///
  /// In en, this message translates to:
  /// **'Dashboard widget'**
  String get wgMedium;

  /// No description provided for @wgMediumBody.
  ///
  /// In en, this message translates to:
  /// **'Battery, temperature, memory and free storage, 2 × 1.'**
  String get wgMediumBody;

  /// No description provided for @wgTile.
  ///
  /// In en, this message translates to:
  /// **'Quick Settings tile'**
  String get wgTile;

  /// No description provided for @wgTileBody.
  ///
  /// In en, this message translates to:
  /// **'Battery level and temperature when you swipe down; tap it to open Monitor.'**
  String get wgTileBody;

  /// No description provided for @wgAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get wgAdd;

  /// No description provided for @wgManualWidget.
  ///
  /// In en, this message translates to:
  /// **'Your launcher can\'t add it from here. Touch and hold an empty spot on the home screen, tap Widgets, then find SystemX.'**
  String get wgManualWidget;

  /// No description provided for @wgManualTile.
  ///
  /// In en, this message translates to:
  /// **'Swipe down twice from the top, tap the pencil (edit) icon, then drag the SystemX tile into place.'**
  String get wgManualTile;

  /// No description provided for @tsWidgets.
  ///
  /// In en, this message translates to:
  /// **'Widgets'**
  String get tsWidgets;

  /// No description provided for @ipSource.
  ///
  /// In en, this message translates to:
  /// **'Answered by'**
  String get ipSource;

  /// No description provided for @ihMonth.
  ///
  /// In en, this message translates to:
  /// **'Last 30 days'**
  String get ihMonth;

  /// No description provided for @ihDaily.
  ///
  /// In en, this message translates to:
  /// **'Day by day'**
  String get ihDaily;

  /// No description provided for @liSpeedMeter.
  ///
  /// In en, this message translates to:
  /// **'Internet speed meter'**
  String get liSpeedMeter;

  /// No description provided for @liSpeedMeterSub.
  ///
  /// In en, this message translates to:
  /// **'Live download and upload speeds, shown side by side'**
  String get liSpeedMeterSub;

  /// No description provided for @phoneTemp.
  ///
  /// In en, this message translates to:
  /// **'Phone temperature'**
  String get phoneTemp;

  /// No description provided for @phoneTempBody.
  ///
  /// In en, this message translates to:
  /// **'Measured on the phone\'s body'**
  String get phoneTempBody;

  /// No description provided for @phoneTempBattery.
  ///
  /// In en, this message translates to:
  /// **'Measured by the battery sensor'**
  String get phoneTempBattery;

  /// No description provided for @chartPhoneTemp.
  ///
  /// In en, this message translates to:
  /// **'Body temperature'**
  String get chartPhoneTemp;

  /// No description provided for @codeImei.
  ///
  /// In en, this message translates to:
  /// **'Show IMEI'**
  String get codeImei;

  /// No description provided for @codeSos.
  ///
  /// In en, this message translates to:
  /// **'Emergency call'**
  String get codeSos;

  /// No description provided for @codesUniversal.
  ///
  /// In en, this message translates to:
  /// **'Codes for this operator aren\'t listed yet. These work on any phone.'**
  String get codesUniversal;

  /// No description provided for @codesReport.
  ///
  /// In en, this message translates to:
  /// **'Wrong or missing code? Tell us'**
  String get codesReport;

  /// No description provided for @specBand.
  ///
  /// In en, this message translates to:
  /// **'Band'**
  String get specBand;

  /// No description provided for @specChannel.
  ///
  /// In en, this message translates to:
  /// **'Channel'**
  String get specChannel;

  /// No description provided for @specUpLink.
  ///
  /// In en, this message translates to:
  /// **'Upload link'**
  String get specUpLink;

  /// No description provided for @specDownLink.
  ///
  /// In en, this message translates to:
  /// **'Download link'**
  String get specDownLink;

  /// No description provided for @linkSpeedHint.
  ///
  /// In en, this message translates to:
  /// **'Speed between the phone and the router, not your internet speed'**
  String get linkSpeedHint;

  /// No description provided for @specNetworkName.
  ///
  /// In en, this message translates to:
  /// **'Network name'**
  String get specNetworkName;

  /// No description provided for @upGroupUsage.
  ///
  /// In en, this message translates to:
  /// **'New or used?'**
  String get upGroupUsage;

  /// No description provided for @upLooksNew.
  ///
  /// In en, this message translates to:
  /// **'Looks new'**
  String get upLooksNew;

  /// No description provided for @upBeenUsed.
  ///
  /// In en, this message translates to:
  /// **'Has been used'**
  String get upBeenUsed;

  /// No description provided for @upCantTell.
  ///
  /// In en, this message translates to:
  /// **'Can\'t tell for sure'**
  String get upCantTell;

  /// No description provided for @specSetupDate.
  ///
  /// In en, this message translates to:
  /// **'First set up'**
  String get specSetupDate;

  /// No description provided for @setupHint.
  ///
  /// In en, this message translates to:
  /// **'Since the last factory reset'**
  String get setupHint;

  /// No description provided for @upSetupDetail.
  ///
  /// In en, this message translates to:
  /// **'{date} ({ago} ago). A new phone shows today\'s date once it\'s set up.'**
  String upSetupDetail(String date, String ago);

  /// No description provided for @upMadeDetail.
  ///
  /// In en, this message translates to:
  /// **'{date} ({ago} ago). The date the phone was built, not sold.'**
  String upMadeDetail(String date, String ago);

  /// No description provided for @upCyclesDetail.
  ///
  /// In en, this message translates to:
  /// **'{count} full charges so far. A new phone shows close to 0.'**
  String upCyclesDetail(int count);

  /// No description provided for @upNewNote.
  ///
  /// In en, this message translates to:
  /// **'A factory reset clears the setup date, so no app can be 100% sure a phone is new. The real activation date is kept by the maker: check it with the phone\'s IMEI (on Samsung, in Samsung Members).'**
  String get upNewNote;

  /// No description provided for @specDownCapacity.
  ///
  /// In en, this message translates to:
  /// **'Download capacity'**
  String get specDownCapacity;

  /// No description provided for @specUpCapacity.
  ///
  /// In en, this message translates to:
  /// **'Upload capacity'**
  String get specUpCapacity;

  /// No description provided for @rangeNow.
  ///
  /// In en, this message translates to:
  /// **'Now'**
  String get rangeNow;

  /// No description provided for @rangeLow.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get rangeLow;

  /// No description provided for @rangeHigh.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get rangeHigh;

  /// No description provided for @trScreenHz.
  ///
  /// In en, this message translates to:
  /// **'This phone\'s screen refreshes up to {hz} Hz. That\'s a separate number: the touch rate can be higher or lower.'**
  String trScreenHz(String hz);

  /// No description provided for @wgSecWidgets.
  ///
  /// In en, this message translates to:
  /// **'Widgets'**
  String get wgSecWidgets;

  /// No description provided for @wgSecShortcuts.
  ///
  /// In en, this message translates to:
  /// **'Home-screen shortcuts'**
  String get wgSecShortcuts;

  /// No description provided for @wgScDataUsage.
  ///
  /// In en, this message translates to:
  /// **'Data usage'**
  String get wgScDataUsage;

  /// No description provided for @wgScDataUsageBody.
  ///
  /// In en, this message translates to:
  /// **'Opens today\'s Wi-Fi and mobile data by app.'**
  String get wgScDataUsageBody;

  /// No description provided for @wgScSpeed.
  ///
  /// In en, this message translates to:
  /// **'Speed meter'**
  String get wgScSpeed;

  /// No description provided for @wgScSpeedBody.
  ///
  /// In en, this message translates to:
  /// **'Opens live download and upload speed.'**
  String get wgScSpeedBody;

  /// No description provided for @wgScCompass.
  ///
  /// In en, this message translates to:
  /// **'Compass'**
  String get wgScCompass;

  /// No description provided for @wgScCompassBody.
  ///
  /// In en, this message translates to:
  /// **'Opens the compass.'**
  String get wgScCompassBody;

  /// No description provided for @wgManualShortcut.
  ///
  /// In en, this message translates to:
  /// **'Your launcher can\'t add shortcuts from here. Touch and hold the SystemX icon instead to see its shortcuts.'**
  String get wgManualShortcut;

  /// No description provided for @netSpeedMeterSub.
  ///
  /// In en, this message translates to:
  /// **'Shows download and upload speed in the status bar and notification'**
  String get netSpeedMeterSub;

  /// No description provided for @netToolWifi.
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi signal strength as you move around'**
  String get netToolWifi;

  /// No description provided for @netToolData.
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi and mobile data used by each app'**
  String get netToolData;

  /// No description provided for @netToolIp.
  ///
  /// In en, this message translates to:
  /// **'Your public IP address and internet provider'**
  String get netToolIp;

  /// No description provided for @relTools.
  ///
  /// In en, this message translates to:
  /// **'Related tools'**
  String get relTools;

  /// No description provided for @relMonitor.
  ///
  /// In en, this message translates to:
  /// **'Live charts for processor, memory, battery and network'**
  String get relMonitor;

  /// No description provided for @relFloating.
  ///
  /// In en, this message translates to:
  /// **'A small live box over other apps'**
  String get relFloating;

  /// No description provided for @relLevel.
  ///
  /// In en, this message translates to:
  /// **'Check whether a surface is flat'**
  String get relLevel;

  /// No description provided for @relCompass.
  ///
  /// In en, this message translates to:
  /// **'Direction from the magnetic sensor'**
  String get relCompass;

  /// No description provided for @relSound.
  ///
  /// In en, this message translates to:
  /// **'Approximate loudness around you'**
  String get relSound;

  /// No description provided for @relLight.
  ///
  /// In en, this message translates to:
  /// **'How bright it is around you'**
  String get relLight;

  /// No description provided for @relMagnet.
  ///
  /// In en, this message translates to:
  /// **'Magnetic field strength nearby'**
  String get relMagnet;

  /// No description provided for @relStorageTest.
  ///
  /// In en, this message translates to:
  /// **'How fast storage reads and writes'**
  String get relStorageTest;

  /// No description provided for @relDeadPixels.
  ///
  /// In en, this message translates to:
  /// **'Full-screen colors to spot dead or stuck pixels'**
  String get relDeadPixels;

  /// No description provided for @relAlerts.
  ///
  /// In en, this message translates to:
  /// **'Charge alarm, alerts and speed meter'**
  String get relAlerts;

  /// No description provided for @notifBlockedTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications are off'**
  String get notifBlockedTitle;

  /// No description provided for @notifBlockedBody.
  ///
  /// In en, this message translates to:
  /// **'SystemX can\'t show the speed meter, live status or alerts until notifications are allowed. Your choices are kept and start as soon as you allow them.'**
  String get notifBlockedBody;

  /// No description provided for @notifAllow.
  ///
  /// In en, this message translates to:
  /// **'Allow'**
  String get notifAllow;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['bn', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'bn':
      return AppLocalizationsBn();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
