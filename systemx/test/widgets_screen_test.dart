import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:systemx/core/router.dart';

import 'fakes.dart';
import 'permissions_test.dart' show go;
import 'test_app.dart';

void main() {
  testWidgets('Add asks Android to place each widget and the tile', (tester) async {
    final api = FakeDeviceApi();
    await pumpApp(tester, api: api);
    await go(tester, Routes.widgets);
    final adds = find.widgetWithText(FilledButton, 'Add');
    expect(adds, findsNWidgets(6));
    for (var i = 0; i < 3; i++) {
      await tester.tap(adds.at(i));
      await tester.pumpAndSettle();
    }
    expect(api.pinned, ['small', 'medium', 'tile']);
    expect(find.byType(SnackBar), findsNothing);
  });

  testWidgets('shortcuts pin data usage, speed meter and compass', (tester) async {
    final api = FakeDeviceApi();
    await pumpApp(tester, api: api);
    await go(tester, Routes.widgets);
    final adds = find.widgetWithText(FilledButton, 'Add');
    for (var i = 3; i < 6; i++) {
      await tester.ensureVisible(adds.at(i));
      await tester.pumpAndSettle();
      // The icon is drawn to a PNG, which needs real async time.
      await tester.runAsync(() async {
        await tester.tap(adds.at(i));
        await Future<void>.delayed(const Duration(milliseconds: 300));
      });
      await tester.pumpAndSettle();
    }
    expect(api.pinned, [
      'data_usage systemx://open/data-usage',
      'speed_meter systemx://open/live/network',
      'compass systemx://open/tools/compass',
    ]);
  });

  testWidgets('without launcher support the manual steps show', (tester) async {
    final api = FakeDeviceApi()..canPin = false;
    await pumpApp(tester, api: api);
    await go(tester, Routes.widgets);
    await tester.tap(find.widgetWithText(FilledButton, 'Add').first);
    await tester.pump();
    expect(find.textContaining('Touch and hold an empty spot'), findsOneWidget);
  });
}
