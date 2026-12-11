import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:systemx/core/router.dart';
import 'package:systemx/core/settings/settings.dart';
import 'package:systemx/features/background/background.dart' show copyConfig;
import 'package:systemx/platform/platform.dart';

import 'fakes.dart';
import 'test_app.dart';

Future<void> go(WidgetTester tester, String location) async {
  final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
  (app.routerConfig! as GoRouter).go(location);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('turning on an alert asks for notifications first', (tester) async {
    final bg = FakeBackgroundApi();
    final api = FakeDeviceApi();
    final perms = FakePermissionApi(api);
    await pumpApp(tester, api: api, permissions: perms, background: bg);
    await go(tester, Routes.alerts);

    await tester.tap(find.text('Charge alarm'));
    await tester.pumpAndSettle();
    expect(find.text('Allow notifications'), findsOneWidget);
    await tester.tap(find.text('Allow'));
    await tester.pumpAndSettle();

    expect(perms.requested, ['notifications']);
    expect(bg.config.chargeAlarm, isTrue);
    await tester.tap(find.text('90%'));
    await tester.pumpAndSettle();
    expect(bg.config.chargeLimit, 90);
    expect(find.text('Notify when the battery reaches 90%'), findsOneWidget);
  });

  testWidgets('live status values can be chosen; one always stays', (tester) async {
    final bg = FakeBackgroundApi()
      ..config = copyConfigForTest(FakeBackgroundApi().config, liveStatus: true, liveItems: ['battery', 'ram']);
    final api = FakeDeviceApi();
    final perms = FakePermissionApi(api)..statuses['notifications'] = 'granted';
    await pumpApp(tester, api: api, permissions: perms, background: bg);
    await go(tester, Routes.alerts);

    // One switch turns on both download and upload, shown apart.
    expect(find.widgetWithText(SwitchListTile, 'Upload'), findsNothing);
    await tester.tap(find.widgetWithText(SwitchListTile, 'Internet speed meter'));
    await tester.pumpAndSettle();
    expect(bg.config.liveItems, ['battery', 'down', 'up', 'ram']); // catalog order
    await tester.tap(find.widgetWithText(SwitchListTile, 'Battery'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(SwitchListTile, 'Internet speed meter'));
    await tester.pumpAndSettle();
    expect(bg.config.liveItems, ['ram']);
    await tester.tap(find.widgetWithText(SwitchListTile, 'RAM in use'));
    await tester.pumpAndSettle();
    expect(bg.config.liveItems, ['ram']); // the last one can't be turned off
  });

  testWidgets('saved on but blocked: switches read off and Allow restarts them', (tester) async {
    final bg = FakeBackgroundApi()
      ..config = copyConfigForTest(FakeBackgroundApi().config, liveStatus: true, liveItems: ['down', 'up']);
    final api = FakeDeviceApi();
    final perms = FakePermissionApi(api); // notifications not allowed yet
    await pumpApp(tester, api: api, permissions: perms, background: bg);
    await go(tester, Routes.alerts);

    expect(find.text('Notifications are off'), findsOneWidget);
    final live = tester.widget<SwitchListTile>(
        find.widgetWithText(SwitchListTile, 'Live status notification'));
    expect(live.value, isFalse);

    bg.saved.clear();
    await tester.tap(find.widgetWithText(FilledButton, 'Allow'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Allow').last); // the explanation sheet
    await tester.pumpAndSettle();
    expect(perms.requested, ['notifications']);
    expect(bg.saved, isNotEmpty); // saved again, so Android starts it
    expect(find.text('Notifications are off'), findsNothing);
    expect(
        tester.widget<SwitchListTile>(find.widgetWithText(SwitchListTile, 'Live status notification')).value,
        isTrue);
  });

  Future<FakeBackgroundApi> liveOn(WidgetTester tester) async {
    final bg = FakeBackgroundApi()
      ..config = copyConfigForTest(FakeBackgroundApi().config, liveStatus: true, overlay: true);
    final api = FakeDeviceApi();
    final perms = FakePermissionApi(api)..statuses['notifications'] = 'granted';
    await pumpApp(tester, api: api, permissions: perms, background: bg);
    await go(tester, Routes.alerts);
    return bg;
  }

  bool liveSwitch(WidgetTester tester) =>
      tester.widget<SwitchListTile>(find.widgetWithText(SwitchListTile, 'Live status notification')).value;

  testWidgets('Stop in the notification stays stopped when another setting changes', (tester) async {
    final bg = await liveOn(tester);
    expect(liveSwitch(tester), isTrue);

    // Stop in the notification: Android saves both off; the app still holds on.
    bg.config = copyConfigForTest(bg.config, liveStatus: false, overlay: false);
    await tester.scrollUntilVisible(find.text('Charge alarm'), 300,
        scrollable: find.byType(Scrollable).first);
    await tester.tap(find.text('Charge alarm'));
    await tester.pumpAndSettle();

    expect(bg.config.chargeAlarm, isTrue);
    expect(bg.config.liveStatus, isFalse);
    expect(bg.config.overlay, isFalse);
    await tester.scrollUntilVisible(find.text('Live status notification'), -300,
        scrollable: find.byType(Scrollable).first);
    expect(liveSwitch(tester), isFalse);
  });

  testWidgets('returning to the app shows live status stopped from the notification', (tester) async {
    final bg = await liveOn(tester);
    bg.config = copyConfigForTest(bg.config, liveStatus: false, overlay: false);
    final saves = bg.saved.length;

    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpAndSettle();

    expect(liveSwitch(tester), isFalse);
    expect(bg.saved.length, saves); // only read, nothing saved back
  });

  testWidgets('refusing notifications keeps the alert off', (tester) async {
    final bg = FakeBackgroundApi();
    final api = FakeDeviceApi();
    final perms = FakePermissionApi(api, answer: 'denied');
    await pumpApp(tester, api: api, permissions: perms, background: bg);
    await go(tester, Routes.alerts);

    await tester.tap(find.text('Live status notification'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Allow'));
    await tester.pumpAndSettle();
    expect(bg.config.liveStatus, isFalse);
    expect(find.textContaining('Notifications are off'), findsOneWidget);
  });

  testWidgets('the temperature unit is shared with widgets and alerts', (tester) async {
    final bg = FakeBackgroundApi();
    final c = await pumpApp(tester, background: bg);
    await c.read(settingsProvider.notifier).setTempUnit(TempUnit.fahrenheit);
    await tester.pumpAndSettle();
    expect(bg.config.fahrenheit, isTrue);
  });

  testWidgets('Monitor shows history and charging sessions', (tester) async {
    await pumpApp(tester);
    await go(tester, Routes.sessions);
    final list = find.byType(Scrollable).last;
    await tester.scrollUntilVisible(find.text('2,140 mA'), 300, scrollable: list);
    expect(find.text('+77%'), findsOneWidget); // the session; the summary shows 77%

    await go(tester, Routes.monitor);
    await tester.scrollUntilVisible(find.text('History'), 400,
        scrollable: find.byType(Scrollable).last);
    expect(find.textContaining('96 readings'), findsOneWidget);
  });

  testWidgets('clear history removes history and test results', (tester) async {
    final bg = FakeBackgroundApi();
    await pumpApp(tester, background: bg);
    await go(tester, Routes.settings);
    await tester.scrollUntilVisible(find.text('Clear all history'), 300,
        scrollable: find.byType(Scrollable).last);
    await tester.ensureVisible(find.text('Clear all history'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Clear all history'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Clear'));
    await tester.pumpAndSettle();
    expect(bg.cleared, isTrue);
    expect(find.text('History cleared'), findsOneWidget);
  });
}

BackgroundConfig copyConfigForTest(BackgroundConfig c, {bool? liveStatus, List<String>? liveItems, bool? overlay}) =>
    copyConfig(c, liveStatus: liveStatus, liveItems: liveItems, overlay: overlay);
