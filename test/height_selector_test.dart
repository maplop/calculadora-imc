import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:imc_calculator/components/height_selector.dart';

void main() {
  testWidgets('HeightSelector muestra altura y responde al slider', (
    WidgetTester testter,
  ) async {
    double newHeight = 0;

    void onChangeHeight(double value) {
      newHeight = value;
    }

    await testter.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: HeightSelector(height: 170, onChangeHeight: onChangeHeight),
        ),
      ),
    );

    // 1. Verificar que se muestra ALTURA
    expect(find.text("ALTURA"), findsOneWidget);

    // 2. Verificar altura inicial 170
    expect(find.text('170'), findsOneWidget);
    expect(find.text('cm'), findsOneWidget);

    // 3. Obtener el slider del widget
    final slider = testter.widget<Slider>(find.byType(Slider));

    // Simulamos cambiar su valor llamando al callback
    slider.onChanged!(180);
    expect(slider.min, 100);
    expect(slider.max, 250);
    expect(slider.divisions, 150);

    // Rehacer el frame
    await testter.pump();

    // 4. Verificar que la función recibió el nuevo valor
    expect(newHeight, 180);
  });

  testWidgets('HeightSelector muestra estilos y colores correctos', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: HeightSelector(height: 170, onChangeHeight: (_) {}),
        ),
      ),
    );

    // --------- Verificar TÍTULO "ALTURA" ---------
    final titleFinder = find.text('ALTURA');
    final titleText = tester.widget<Text>(titleFinder);

    expect(titleText.style!.fontSize, 20);
    expect(titleText.style!.fontWeight, FontWeight.w900);
    // No puedo acceder a AppColors.primary directamente sin importarlos,
    // pero sí comparar con el mismo valor si lo importas.

    // --------- Verificar número "170" ---------
    final valueFinder = find.text('170');
    final valueText = tester.widget<Text>(valueFinder);

    expect(valueText.style!.fontSize, 36);

    // --------- Verificar texto "cm" ---------
    final cmFinder = find.text('cm');
    final cmText = tester.widget<Text>(cmFinder);

    expect(cmText.style!.fontSize, 22);
    expect(cmText.style!.fontWeight, FontWeight.w500);

    // Aquí verificamos que el color tiene opacidad 0.5
    expect(cmText.style!.color!.a, equals(0.5));
  });
}
