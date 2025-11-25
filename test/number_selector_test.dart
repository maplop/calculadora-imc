import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:imc_calculator/components/number_selector.dart';

void main() {
  testWidgets('NumberSelector muestra título y valor correctamente', (
    WidgetTester tester,
  ) async {
    bool incremented = false;
    bool decremented = false;

    void onIncrement() {
      incremented = true;
    }

    void onDecrement() {
      decremented = true;
    }

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: NumberSelector(
            title: 'Edad',
            secondaryText: 'años',
            value: 25,
            onIncrement: onIncrement,
            onDecrement: onDecrement,
          ),
        ),
      ),
    );

    // Verificar título
    expect(find.text('EDAD'), findsOneWidget);

    // Verificar secondaryText
    expect(find.text('años'), findsOneWidget);

    // Verificar valor
    expect(find.text('25'), findsOneWidget);

    // Botón de incrementar
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    // Botón de decrementar
    await tester.tap(find.byIcon(Icons.remove));
    await tester.pump();

    expect(incremented, true);
    expect(decremented, true);
  });
}
