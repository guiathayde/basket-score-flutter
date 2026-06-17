// Basic widget tests for the basketball scoreboard.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:basket_score/app.dart';
import 'package:basket_score/main_view_model.dart';

// Wraps MyApp with the same ViewModel provider used in main().
Widget _testApp() {
  return ChangeNotifierProvider(
    create: (_) => MainViewModel(),
    child: const MyApp(),
  );
}

void main() {
  testWidgets('score starts at zero and a shot updates it',
      (WidgetTester tester) async {
    await tester.pumpWidget(_testApp());
    await tester.pumpAndSettle();

    // The scoreboard starts at 0 x 0.
    expect(find.text('0  x  0'), findsOneWidget);

    // Tap "2 Points" for team 1 (the first of the two such buttons).
    await tester.tap(find.text('2 Points').first);
    await tester.pump();

    expect(find.text('2  x  0'), findsOneWidget);
  });

  testWidgets('undo is disabled initially, enabled after a shot, single use',
      (WidgetTester tester) async {
    await tester.pumpWidget(_testApp());
    await tester.pumpAndSettle();

    ElevatedButton undoButton() => tester.widget<ElevatedButton>(
          find.ancestor(
            of: find.text('Undo Shot'),
            matching: find.byType(ElevatedButton),
          ),
        );

    // No shot yet -> Undo is disabled.
    expect(undoButton().onPressed, isNull);

    // Make a 3-point shot for team 2.
    await tester.tap(find.text('3 Points').last);
    await tester.pump();
    expect(find.text('0  x  3'), findsOneWidget);

    // Now Undo is enabled.
    expect(undoButton().onPressed, isNotNull);

    // Undo it -> score back to 0 and Undo disabled again (single undo).
    await tester.tap(find.text('Undo Shot'));
    await tester.pump();
    expect(find.text('0  x  0'), findsOneWidget);
    expect(undoButton().onPressed, isNull);
  });
}
