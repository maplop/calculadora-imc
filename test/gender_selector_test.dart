import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:imc_calculator/components/gender_selector.dart';
import 'package:imc_calculator/core/app_colors.dart';

void main() {
  group('GenderSelector Widget Test', () {
    testWidgets('Muestra texto e icono correctamente y responde al tap', (
      WidgetTester tester,
    ) async {
      bool tapped = false;

      // Construir widget
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: GenderSelector(
              text: 'Hombre',
              icon: Icons.male,
              selectedGender: null,
              onChangeGender: () {
                tapped = true;
              },
            ),
          ),
        ),
      );

      // Verificar texto
      expect(find.text('HOMBRE'), findsOneWidget);

      // Verificar icono
      expect(find.byIcon(Icons.male), findsOneWidget);

      // Verificar color inicial (no seleccionado)
      final containerFinder = find
          .descendant(
            of: find.byType(GenderSelector),
            matching: find.byType(Container),
          )
          .first;
      final container = tester.widget<Container>(containerFinder);
      final decoration = container.decoration as BoxDecoration;
      expect(decoration.color, Colors.white);

      // Simular tap
      await tester.tap(find.byType(GestureDetector));
      await tester.pumpAndSettle();

      // Verificar callback
      expect(tapped, true);
    });

    testWidgets('Cambia color y escala cuando está seleccionado', (
      WidgetTester tester,
    ) async {
      // Widget seleccionado
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: GenderSelector(
              text: 'Mujer',
              icon: Icons.female,
              selectedGender: 'Mujer', // seleccionado
              onChangeGender: () {},
            ),
          ),
        ),
      );

      // Verificar color del contenedor principal
      final containerFinder = find
          .descendant(
            of: find.byType(GenderSelector),
            matching: find.byType(Container),
          )
          .first;
      final container = tester.widget<Container>(containerFinder);
      final decoration = container.decoration as BoxDecoration;
      expect(decoration.color, AppColors.primary);

      // Verificar color del círculo del icono
      final circleFinder = find
          .descendant(
            of: find.byType(GenderSelector),
            matching: find.byType(Container),
          )
          .at(1); // el segundo Container es el círculo
      final circle = tester.widget<Container>(circleFinder);
      final circleDecoration = circle.decoration as BoxDecoration;
      expect(circleDecoration.color, Color(0xFFFCC169));

      // Verificar escala de AnimatedScale
      final scaleFinder = find.byType(AnimatedScale);
      final animatedScale = tester.widget<AnimatedScale>(scaleFinder);
      expect(animatedScale.scale, 1.05);
    });
  });
}
