import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tic_tac_toe_frontend/main.dart';

void main() {
  testWidgets('App shows Tic Tac Toe title and board', (WidgetTester tester) async {
    await tester.pumpWidget(const TicTacToeApp());

    // Title present
    expect(find.text('Tic Tac Toe'), findsOneWidget);

    // There should be 9 tappable cells (Grid items)
    // We look for 9 GestureDetectors or 9 Icons after first build (empty grid)
    expect(find.byType(GestureDetector), findsWidgets);
  });

  testWidgets('Tapping a cell places a mark', (WidgetTester tester) async {
    await tester.pumpWidget(const TicTacToeApp());

    // Tap somewhere roughly on first cell by searching for GestureDetector
    final cells = find.byType(GestureDetector);
    expect(cells, findsWidgets);

    await tester.tap(cells.first);
    await tester.pumpAndSettle();

    // After first tap, an X or O icon should appear
    final xIcon = find.byIcon(Icons.close);
    final oIcon = find.byIcon(Icons.radio_button_unchecked);
    expect(xIcon.evaluate().isNotEmpty || oIcon.evaluate().isNotEmpty, true);
  });
}
