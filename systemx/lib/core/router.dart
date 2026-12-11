import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/apps/apps_screen.dart';
import '../features/apps/data_usage.dart';
import '../features/apps/screen_time.dart';
import '../features/background/alerts_screen.dart';
import '../features/background/battery_health.dart';
import '../features/background/charging_sessions.dart';
import '../features/device/category_screen.dart';
import '../features/device/device_data.dart';
import '../features/device/device_screen.dart';
import '../features/device/search_screen.dart';
import '../features/home/home_screen.dart';
import '../features/live/live_screens.dart';
import '../features/live/wifi_meter.dart';
import '../features/monitor/monitor_screen.dart';
import '../features/onboarding/onboarding_screen.dart';
import '../features/settings/policy_screen.dart';
import '../features/settings/privacy_screen.dart';
import '../features/settings/settings_screen.dart';
import '../features/shell/app_shell.dart';
import '../features/tests/checkup_screen.dart';
import '../features/tests/report_screen.dart';
import '../features/tests/test_catalog.dart';
import '../features/tests/tests_screen.dart';
import '../features/tools/display_tools.dart';
import '../features/tools/floating_monitor.dart';
import '../features/tools/ip_lookup.dart';
import '../features/tools/measure_tools.dart';
import '../features/tools/stress_test.dart';
import '../features/tools/tools_screen.dart';
import '../features/tools/widgets_screen.dart';
import '../features/tools/used_phone_screen.dart';
import 'settings/settings.dart';

abstract final class Routes {
  static const welcome = '/welcome';
  static const home = '/home';
  static const device = '/device';
  static const search = '/device/search';
  static const apps = '/apps';
  static const tests = '/tests';
  static const tools = '/tools';
  static const monitor = '/tools/monitor';
  static const floating = '/tools/floating';
  static const level = '/tools/level';
  static const compass = '/tools/compass';
  static const soundMeter = '/tools/sound';
  static const lightMeter = '/tools/light';
  static const magnet = '/tools/magnet';
  static const ipLookup = '/tools/ip';
  static const widgets = '/tools/widgets';
  static const settings = '/settings';
  static const privacy = '/settings/privacy';
  static const policy = '/settings/policy';
  static const alerts = '/settings/alerts';
  static const sessions = '/sessions';
  static const batteryHealth = '/battery-health';
  static const screenTime = '/screen-time';
  static const dataUsage = '/data-usage';
  static const wifiMeter = '/tools/wifi';
  static const stress = '/tools/stress';
  static const usedPhone = '/tools/used-phone';
  static const refreshRate = '/tools/refresh';
  static const touchRate = '/tools/touch';

  static String category(DeviceCategory c) => '$device/${c.name}';
  static String live(LiveMetric m) => '/live/${m.name}';
  static const checkup = '/checkup';
  static String runTest(HwTest t) => '/test/${t.name}';
  static String report(int index) => '/report/$index';
}

final routerProvider = Provider<GoRouter>((ref) {
  // Read once: the router is created at startup and onboarding navigates
  // explicitly when it finishes, so it never needs rebuilding.
  final onboarded = ref.read(settingsProvider).onboardingDone;

  return GoRouter(
    initialLocation: onboarded ? Routes.home : Routes.welcome,
    routes: [
      GoRoute(
        path: Routes.welcome,
        builder: (_, _) => const OnboardingScreen(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (_, _, shell) => AppShell(shell: shell),
        branches: [
          StatefulShellBranch(routes: [
            GoRoute(path: Routes.home, builder: (_, _) => const HomeScreen()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: Routes.device,
              builder: (_, _) => const DeviceScreen(),
              routes: [
                GoRoute(
                  path: 'search',
                  builder: (_, _) => const SearchScreen(),
                ),
                GoRoute(
                  path: ':category',
                  redirect: (_, state) =>
                      DeviceCategory.byName(state.pathParameters['category']!) ==
                              null
                          ? Routes.device
                          : null,
                  builder: (_, state) => CategoryScreen(
                    category: DeviceCategory.byName(
                        state.pathParameters['category']!)!,
                  ),
                ),
              ],
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: Routes.tests, builder: (_, _) => const TestsScreen()),
          ]),
          StatefulShellBranch(routes: [
            // Only the tab itself lives in the shell. Each tool is a
            // full-screen route below, so it opens the same way from the
            // Tools tab, Home's live pages, shortcuts and notifications.
            // (A tool inside this branch, opened from a full-screen page,
            // would land under that page and break the tab's navigation.)
            GoRoute(path: Routes.tools, builder: (_, _) => const ToolsScreen()),
          ]),
        ],
      ),
      // Notifications from earlier versions open "/monitor".
      GoRoute(path: '/monitor', redirect: (_, _) => Routes.monitor),
      GoRoute(path: Routes.monitor, builder: (_, _) => const MonitorScreen()),
      GoRoute(path: Routes.floating, builder: (_, _) => const FloatingMonitorScreen()),
      GoRoute(path: Routes.level, builder: (_, _) => const LevelScreen()),
      GoRoute(path: Routes.compass, builder: (_, _) => const CompassScreen()),
      GoRoute(path: Routes.soundMeter, builder: (_, _) => const SoundMeterScreen()),
      GoRoute(path: Routes.lightMeter, builder: (_, _) => const LightMeterScreen()),
      GoRoute(path: Routes.magnet, builder: (_, _) => const MagnetScreen()),
      GoRoute(path: Routes.ipLookup, builder: (_, _) => const IpLookupScreen()),
      GoRoute(path: Routes.widgets, builder: (_, _) => const WidgetsScreen()),
      GoRoute(path: Routes.apps, builder: (_, _) => const AppsScreen()),
      GoRoute(path: Routes.checkup, builder: (_, _) => const CheckupScreen()),
      GoRoute(path: Routes.sessions, builder: (_, _) => const SessionsScreen()),
      GoRoute(
          path: Routes.batteryHealth,
          builder: (_, _) => const BatteryHealthScreen()),
      GoRoute(path: Routes.screenTime, builder: (_, _) => const ScreenTimeScreen()),
      GoRoute(path: Routes.dataUsage, builder: (_, _) => const DataUsageScreen()),
      GoRoute(path: Routes.wifiMeter, builder: (_, _) => const WifiMeterScreen()),
      GoRoute(path: Routes.stress, builder: (_, _) => const StressTestScreen()),
      GoRoute(path: Routes.usedPhone, builder: (_, _) => const UsedPhoneScreen()),
      GoRoute(path: Routes.refreshRate, builder: (_, _) => const RefreshRateScreen()),
      GoRoute(path: Routes.touchRate, builder: (_, _) => const TouchRateScreen()),
      GoRoute(
        path: '/test/:test',
        redirect: (_, state) =>
            HwTest.byName(state.pathParameters['test']!) == null ? Routes.tests : null,
        builder: (_, state) =>
            SingleTestScreen(test: HwTest.byName(state.pathParameters['test']!)!),
      ),
      GoRoute(
        path: '/report/:index',
        builder: (_, state) =>
            ReportScreen(index: int.tryParse(state.pathParameters['index']!) ?? 0),
      ),
      GoRoute(
        path: '/live/:metric',
        redirect: (_, state) => LiveMetric.values
                .any((m) => m.name == state.pathParameters['metric'])
            ? null
            : Routes.home,
        builder: (_, state) => LiveDetailScreen(
          metric: LiveMetric.values
              .byName(state.pathParameters['metric']!),
        ),
      ),
      GoRoute(
        path: Routes.settings,
        builder: (_, _) => const SettingsScreen(),
        routes: [
          GoRoute(path: 'privacy', builder: (_, _) => const PrivacyScreen()),
          GoRoute(path: 'policy', builder: (_, _) => const PolicyScreen()),
          GoRoute(path: 'alerts', builder: (_, _) => const AlertsScreen()),
        ],
      ),
    ],
  );
});
