import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';
import 'package:systemx/features/tools/ip_lookup.dart';
import 'package:systemx/app.dart';
import 'package:systemx/core/settings/settings.dart';
import 'package:systemx/features/device/share.dart';
import 'package:systemx/features/background/background.dart';
import 'package:systemx/features/live/live_data.dart';
import 'package:systemx/features/play/play.dart';
import 'package:systemx/features/tests/impl/system_tests.dart';
import 'package:systemx/features/tests/report_pdf.dart';
import 'package:systemx/features/tests/test_catalog.dart';
import 'package:systemx/features/tests/test_results.dart';
import 'dart:io';
import 'dart:typed_data';
import 'package:systemx/platform/platform.dart';

import 'fakes.dart';

/// Starts the real app on fake platform data. Returns the container so tests
/// can read providers.
Future<ProviderContainer> pumpApp(
  WidgetTester tester, {
  FakeDeviceApi? api,
  FakePermissionApi? permissions,
  bool onboarded = true,
  List<(String, String)>? shared,
  Stream<List<double>> Function(int type)? sensorReadings,
  FakeHardwareTestApi? hardware,
  MemoryResultsStore? results,
  List<(Uint8List, String)>? sharedFiles,
  FakeBackgroundApi? background,
  FakePlayApi? play,
  Stream<String> Function()? volumeKeys,
  Stream<double> Function()? soundLevels,
  Future<IpInfo> Function()? ipLookup,
}) async {
  SharedPreferencesAsyncPlatform.instance =
      InMemorySharedPreferencesAsync.empty();
  final prefs = await SharedPreferencesWithCache.create(
    cacheOptions: const SharedPreferencesWithCacheOptions(
        allowList: SettingsNotifier.keys),
  );
  final device = api ?? FakeDeviceApi();
  final c = ProviderContainer(overrides: [
    prefsProvider.overrideWithValue(prefs),
    deviceApiProvider.overrideWithValue(device),
    permissionApiProvider
        .overrideWithValue(permissions ?? FakePermissionApi(device)),
    shareTextProvider.overrideWithValue(
        (text, subject) async => shared?.add((text, subject))),
    livePollingProvider.overrideWithValue(false),
    playApiProvider.overrideWithValue(play ?? FakePlayApi()),
    backgroundApiProvider.overrideWithValue(background ?? FakeBackgroundApi()),
    hardwareTestApiProvider.overrideWithValue(hardware ?? FakeHardwareTestApi()),
    resultsStoreProvider.overrideWithValue(results ?? MemoryResultsStore()),
    gnssStatusProvider.overrideWithValue(() => const Stream.empty()),
    // Real file I/O can't finish in widget-test fake time; the speed test
    // has its own unit test.
    tempDirProvider.overrideWithValue(
        () async => throw const FileSystemException('no temp dir in widget tests')),
    shareFileProvider.overrideWithValue((bytes, name, subject) async {
      sharedFiles?.add((bytes, name));
      return true;
    }),
    volumeKeysProvider.overrideWithValue(volumeKeys ?? () => const Stream.empty()),
    sensorReadingsProvider.overrideWithValue(
        sensorReadings ?? (_) => const Stream.empty()),
    soundLevelsProvider.overrideWithValue(soundLevels ?? () => const Stream.empty()),
    // Tests never touch the network.
    ipLookupProvider.overrideWithValue(ipLookup ?? () async => throw const IpLookupException(false)),
  ]);
  addTearDown(c.dispose);
  if (onboarded) await c.read(settingsProvider.notifier).completeOnboarding();

  tester.view.physicalSize = const Size(1080, 2400);
  tester.view.devicePixelRatio = 2.625;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(UncontrolledProviderScope(
    container: c,
    child: const SystemXApp(),
  ));
  await tester.pumpAndSettle();
  return c;
}

/// Unmounts the app so live timers are cancelled before the test ends.
Future<void> unmount(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox());
  await tester.pump();
}

/// Saves a full checkup where every test passed, so the Home score shows.
Future<void> passCheckup(ProviderContainer c) async {
  final at = DateTime.now();
  await c.read(testHistoryProvider.notifier).saveCheckup(Checkup(at, [
    TestResult(HwTest.speaker, TestStatus.passed, at: at),
    TestResult(HwTest.deadPixels, TestStatus.passed, at: at),
  ]));
}
