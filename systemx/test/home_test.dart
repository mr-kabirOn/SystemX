import 'package:flutter_test/flutter_test.dart';
import 'package:systemx/features/live/live_data.dart';
import 'package:systemx/features/tests/test_catalog.dart';
import 'package:systemx/features/tests/test_results.dart';

import 'test_app.dart';

void main() {
  testWidgets('no score until a checkup has run, then the real score',
      (tester) async {
    final c = await pumpApp(tester);
    await c.read(liveProvider.notifier).tick();
    await tester.pumpAndSettle();

    // Never a guessed 100 (or a scary 0) before any test.
    expect(find.text('Run a full checkup to get your health score.'), findsOneWidget);
    expect(find.text('100'), findsNothing);
    expect(find.text('0'), findsNothing);

    final at = DateTime.now();
    await c.read(testHistoryProvider.notifier).saveCheckup(Checkup(at, [
      TestResult(HwTest.speaker, TestStatus.passed, at: at),
      TestResult(HwTest.deadPixels, TestStatus.passed, at: at),
    ]));
    await tester.pumpAndSettle();
    expect(find.text('Run a full checkup to get your health score.'), findsNothing);
    expect(find.textContaining(RegExp(r'^\d{1,3}$')), findsOneWidget);
  });

  testWidgets('tapping the empty score opens the full checkup', (tester) async {
    final c = await pumpApp(tester);
    await c.read(liveProvider.notifier).tick();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Run a full checkup to get your health score.'));
    await tester.pumpAndSettle();
    expect(find.text('Full checkup'), findsWidgets);
  });
}
