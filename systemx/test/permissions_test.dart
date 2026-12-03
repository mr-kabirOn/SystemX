import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:systemx/core/router.dart';
import 'package:systemx/features/device/device_data.dart';
import 'package:systemx/features/device/spec_sheets.dart';
import 'package:systemx/features/live/live_data.dart';
import 'package:systemx/features/live/live_screens.dart';
import 'package:systemx/platform/platform.dart';

import 'fakes.dart';
import 'test_app.dart';

Future<void> go(WidgetTester tester, String location) async {
  final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
  (app.routerConfig! as GoRouter).go(location);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('Wi-Fi name: explain, ask, then show it', (tester) async {
    final api = FakeDeviceApi();
    final perms = FakePermissionApi(api);
    await pumpApp(tester, api: api, permissions: perms);
    await go(tester, Routes.category(DeviceCategory.network));

    expect(find.text('Hidden by Android'), findsOneWidget);
    await tester.tap(find.text('Network name'));
    await tester.pumpAndSettle();
    expect(find.text('Show the Wi-Fi name'), findsOneWidget);

    await tester.tap(find.text('Allow'));
    await tester.pumpAndSettle();
    expect(perms.requested, ['location']);
    expect(find.text('HomeNet'), findsOneWidget);
  });

  testWidgets('live Network page: tapping the hidden Wi-Fi name asks for Location',
      (tester) async {
    final api = FakeDeviceApi();
    final perms = FakePermissionApi(api);
    final c = await pumpApp(tester, api: api, permissions: perms);
    await c.read(liveProvider.notifier).tick();
    await go(tester, Routes.live(LiveMetric.network));
    await tester.scrollUntilVisible(find.text('Hidden by Android'), 300,
        scrollable: find.byType(Scrollable).last);
    await tester.tap(find.text('Hidden by Android'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Allow'));
    await tester.pumpAndSettle();
    expect(perms.requested, ['location']);
    expect(find.text('HomeNet'), findsOneWidget);
  });

  testWidgets('"Not now" never shows the Android dialog', (tester) async {
    final api = FakeDeviceApi();
    final perms = FakePermissionApi(api);
    await pumpApp(tester, api: api, permissions: perms);
    await go(tester, Routes.category(DeviceCategory.network));

    await tester.tap(find.text('Network name'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Not now'));
    await tester.pumpAndSettle();
    expect(perms.requested, isEmpty);
    expect(find.text('Hidden by Android'), findsOneWidget);
  });

  testWidgets('a blocked permission offers the settings screen',
      (tester) async {
    final api = FakeDeviceApi();
    final perms = FakePermissionApi(api)..statuses['phone'] = 'blocked';
    await pumpApp(tester, api: api, permissions: perms);
    await go(tester, Routes.category(DeviceCategory.sim));

    await tester.tap(find.text('SIM details'));
    await tester.pumpAndSettle();
    expect(find.textContaining("won't ask again"), findsOneWidget);
    await tester.tap(find.text('Open settings'));
    await tester.pumpAndSettle();
    expect(perms.requested, isEmpty);
    expect(api.opened, ['app_details']);
  });

  testWidgets('Location allowed but off opens Location settings',
      (tester) async {
    final api = FakeDeviceApi();
    final perms = FakePermissionApi(api)..statuses['location'] = 'granted';
    await pumpApp(tester, api: api, permissions: perms);
    await go(tester, Routes.category(DeviceCategory.network));

    await tester.tap(find.text('Network name'));
    await tester.pumpAndSettle();
    expect(api.opened, [SettingsActions.location]);
  });

  testWidgets('SIM: balance check dials, Phone permission adds slots',
      (tester) async {
    final api = FakeDeviceApi();
    final perms = FakePermissionApi(api);
    await pumpApp(tester, api: api, permissions: perms);
    await go(tester, Routes.category(DeviceCategory.sim));

    // Known from the SIM's MCC+MNC even without the permission.
    expect(find.text('GRAMEENPHONE'), findsOneWidget);
    await tester.tap(find.text('*566#'));
    await tester.tap(find.text('*121*1*4#'));
    await tester.tap(find.text('*2#').first);
    expect(api.dialed, ['*566#', '*121*1*4#', '*2#']);

    final list = find.byType(Scrollable).last;
    await tester.scrollUntilVisible(find.text('SIM details'), 300, scrollable: list);
    await tester.tap(find.text('SIM details'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Allow'));
    await tester.pumpAndSettle();
    // With the permission, both SIMs get their codes.
    await tester.scrollUntilVisible(find.text('ROBI'), -300, scrollable: list);
    expect(find.text('*222#'), findsOneWidget);
    expect(find.text('*8444*88#'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('SIM 1'), 300, scrollable: list);
    expect(find.text('SIM 1'), findsOneWidget);
  });

  testWidgets('SIM from an unlisted operator gets codes that work anywhere',
      (tester) async {
    final api = _ForeignSimApi();
    await pumpApp(tester, api: api);
    await go(tester, Routes.category(DeviceCategory.sim));
    expect(find.textContaining("aren't listed yet"), findsOneWidget);
    await tester.tap(find.text('*#06#'));
    expect(api.dialed, ['*#06#']);
    expect(find.text('Emergency call'), findsOneWidget);
  });

  testWidgets('Privacy screen shows and changes real statuses',
      (tester) async {
    final api = FakeDeviceApi();
    final perms = FakePermissionApi(api);
    await pumpApp(tester, api: api, permissions: perms);
    await go(tester, Routes.privacy);

    expect(find.text('Not allowed'), findsNWidgets(5));
    await tester.tap(find.text('Location'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Allow'));
    await tester.pumpAndSettle();
    expect(find.text('Allowed'), findsOneWidget);

    // Once allowed, only Android Settings can take it back.
    await tester.tap(find.text('Location'));
    await tester.pumpAndSettle();
    expect(api.opened, ['app_details']);
  });
}

class _ForeignSimApi extends FakeDeviceApi {
  @override
  Future<SimInfo> sim() async {
    final s = await super.sim();
    s.simOperator = '22201';
    s.simOperatorName = 'TIM';
    s.cards = [];
    return s;
  }
}
