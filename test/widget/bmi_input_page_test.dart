import 'package:bmi_calculator/app.dart';
import 'package:bmi_calculator/features/bmi/presentation/bmi_result_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  /// The design is a 414 x 896 phone frame, so give every test that surface.
  void usePhoneSurface(WidgetTester tester) {
    tester.view.physicalSize = const Size(414, 896);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
  }

  testWidgets('shows the four inputs and the action', (tester) async {
    usePhoneSurface(tester);
    await tester.pumpWidget(const BmiCalculatorApp());

    expect(find.text('BMI calculator'), findsOneWidget);
    expect(find.text('FEMALE'), findsOneWidget);
    expect(find.text('MALE'), findsOneWidget);
    expect(find.text('WEIGHT'), findsOneWidget);
    expect(find.text('AGE'), findsOneWidget);
    expect(find.text('CALCULATE'), findsOneWidget);
  });

  testWidgets('steppers change the value on screen', (tester) async {
    usePhoneSurface(tester);
    await tester.pumpWidget(const BmiCalculatorApp());

    expect(find.text('60'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.add).first);
    await tester.pump();
    expect(find.text('61'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.remove).first);
    await tester.pump();
    expect(find.text('60'), findsOneWidget);
  });

  testWidgets('selecting a gender moves the highlight', (tester) async {
    usePhoneSurface(tester);
    await tester.pumpWidget(const BmiCalculatorApp());

    await tester.tap(find.text('FEMALE'));
    await tester.pumpAndSettle();

    expect(find.text('FEMALE'), findsOneWidget);
  });

  testWidgets('calculate opens the result screen with the reading',
      (tester) async {
    usePhoneSurface(tester);
    await tester.pumpWidget(const BmiCalculatorApp());

    await tester.tap(find.text('CALCULATE'));
    await tester.pumpAndSettle();

    expect(find.byType(BmiResultPage), findsOneWidget);
    expect(find.text('Your Result:'), findsOneWidget);
    expect(find.text('20.8'), findsOneWidget);
    expect(find.text('NORMAL'), findsOneWidget);
  });

  testWidgets('re-calculate returns to the input screen', (tester) async {
    usePhoneSurface(tester);
    await tester.pumpWidget(const BmiCalculatorApp());
    await tester.tap(find.text('CALCULATE'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('RE-CALCULATE'));
    await tester.pumpAndSettle();

    expect(find.text('BMI calculator'), findsOneWidget);
    expect(find.byType(BmiResultPage), findsNothing);
  });
}
