import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:testing_flutter_apps/screen/arithmetic.dart';

void main() {
  testWidgets('Should have a title', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: ArithemticScreen(),
      ),
    );
    Finder title = find.text('Arithmetic Operations');
    expect(title, findsOneWidget);
  });
  testWidgets("add two numbers", (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: ArithemticScreen(),
      ),
    );
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).first, '1');
    await tester.enterText(find.byType(TextField).last, '2');

    // await tester.tap(find.byType(ElevatedButton).at(0));
    await tester.tap(find.widgetWithText(ElevatedButton, "Add"));
    await tester.pumpAndSettle();

    expect(find.text('Result : 3'), findsWidgets);
  });

  testWidgets("substract two numbers", (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: ArithemticScreen(),
      ),
    );
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).first, '1');
    await tester.enterText(find.byType(TextField).last, '2');

    await tester.tap(find.byType(ElevatedButton).at(1));
    await tester.pumpAndSettle();

    expect(find.text('Result : -1'), findsWidgets);
  });
}



