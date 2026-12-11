import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:systemx/core/router.dart';
import 'package:systemx/features/device/device_data.dart';
import 'package:systemx/features/live/live_screens.dart';
import 'package:systemx/features/tools/tools_screen.dart';
import 'package:systemx/ui/widgets/cards.dart';

import 'permissions_test.dart' show go;
import 'test_app.dart';

void main() {
  testWidgets('every tool tile opens its page', (tester) async {
    await pumpApp(tester);
    await go(tester, Routes.tools);
    final labels = [
      for (final e in find.byType(ToolTile, skipOffstage: false).evaluate())
        (e.widget as ToolTile).tool.label,
    ];
    expect(labels.length, greaterThan(15));
    for (final label in labels) {
      await go(tester, Routes.tools);
      final tile = find.widgetWithText(ToolTile, label);
      await tester.scrollUntilVisible(tile, 200, scrollable: find.byType(Scrollable).last);
      await tester.tap(tile);
      await tester.pumpAndSettle();
      expect(find.byType(ToolsScreen).hitTestable(), findsNothing, reason: label);
      expect(tester.takeException(), isNull, reason: label);
    }
  });

  // Opening a tool from a full-screen page used to put it inside the Tools
  // tab's own stack, under that page; the tab then ignored every tap.
  testWidgets('tools opened from Home pages keep the Tools tab working', (tester) async {
    await pumpApp(tester);
    await go(tester, Routes.home);
    await tester.tap(find.text('NETWORK'));
    await tester.pumpAndSettle();
    for (final label in ['IP lookup', 'Wi-Fi signal meter', 'Data usage']) {
      final link = find.text(label);
      await tester.scrollUntilVisible(link, 200, scrollable: find.byType(Scrollable).last);
      await tester.ensureVisible(link);
      await tester.pumpAndSettle();
      await tester.tap(link);
      await tester.pumpAndSettle();
      expect(find.byType(LiveDetailScreen).hitTestable(), findsNothing, reason: label);
      await tester.pageBack();
      await tester.pumpAndSettle();
    }
    expect(tester.takeException(), isNull);
    await tester.pageBack();
    await tester.pumpAndSettle();

    await tester.tap(find.text('Tools').last);
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(ToolTile, 'Monitor'));
    await tester.pumpAndSettle();
    expect(find.byType(ToolsScreen).hitTestable(), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('related tools on Device and Home pages open their tools', (tester) async {
    await pumpApp(tester);
    for (final (page, link) in [
      (Routes.category(DeviceCategory.display), 'Refresh rate test'),
      (Routes.category(DeviceCategory.sensors), 'Bubble level'),
      (Routes.live(LiveMetric.battery), 'Battery health'),
      (Routes.live(LiveMetric.cpu), 'CPU stress test'),
    ]) {
      await go(tester, page);
      final row = find.widgetWithText(CategoryRow, link);
      await tester.scrollUntilVisible(row, 300, scrollable: find.byType(Scrollable).last);
      await tester.ensureVisible(row);
      await tester.pumpAndSettle();
      await tester.tap(row);
      await tester.pumpAndSettle();
      expect(find.widgetWithText(CategoryRow, link).hitTestable(), findsNothing, reason: link);
      expect(tester.takeException(), isNull, reason: link);
    }
  });
}
