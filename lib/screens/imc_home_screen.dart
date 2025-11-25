import 'package:flutter/material.dart';
import 'package:imc_calculator/components/gender_selector.dart';
import 'package:imc_calculator/components/height_selector.dart';
import 'package:imc_calculator/components/number_selector.dart';
import 'package:imc_calculator/core/app_colors.dart';
import 'package:imc_calculator/core/text_styles.dart';
import 'package:imc_calculator/screens/imc_info_screen.dart';

class ImcHomeScreen extends StatefulWidget {
  const ImcHomeScreen({super.key});

  @override
  State<ImcHomeScreen> createState() => _ImcHomeScreenState();
}

class _ImcHomeScreenState extends State<ImcHomeScreen> {
  //Gender Selector
  String selectedGender = 'Femenino';

  //Height Selector
  double height = 170;

  // Age & Weight Selector
  int age = 25;
  int weight = 65;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: IntrinsicHeight(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      "Ingresa tus Datos",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        color: AppColors.secondary,
                      ),
                    ),
                    Text(
                      "Completa la información para calcular tu IMC",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: AppColors.secondary.withValues(alpha: 0.5),
                      ),
                    ),

                    SizedBox(height: 16),

                    Row(
                      children: [
                        Expanded(
                          child: GenderSelector(
                            text: "Femenino",
                            icon: Icons.woman,
                            selectedGender: selectedGender,
                            onChangeGender: () => setState(() {
                              selectedGender = "Femenino";
                            }),
                          ),
                        ),
                        SizedBox(width: 16),
                        Expanded(
                          child: GenderSelector(
                            text: "Masculino",
                            icon: Icons.man,
                            selectedGender: selectedGender,
                            onChangeGender: () => setState(() {
                              selectedGender = "Masculino";
                            }),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 16),

                    HeightSelector(
                      height: height,
                      onChangeHeight: (value) {
                        setState(() {
                          height = value;
                        });
                      },
                    ),

                    SizedBox(height: 16),

                    Row(
                      children: [
                        Expanded(
                          child: NumberSelector(
                            title: "Edad",
                            secondaryText: "años",
                            value: age,
                            onDecrement: () => setState(() {
                              age--;
                            }),
                            onIncrement: () => setState(() {
                              age++;
                            }),
                          ),
                        ),
                        SizedBox(width: 16),
                        Expanded(
                          child: NumberSelector(
                            title: "Peso",
                            secondaryText: "kg",
                            value: weight,
                            onDecrement: () => setState(() {
                              weight--;
                            }),
                            onIncrement: () => setState(() {
                              weight++;
                            }),
                          ),
                        ),
                      ],
                    ),

                    // 👇 Este Spacer empuja el botón al fondo cuando sobra espacio
                    Spacer(),

                    Padding(
                      padding: const EdgeInsets.only(top: 16),
                      child: SizedBox(
                        height: 72,
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => ImcInfoScreen(
                                  gender: selectedGender,
                                  height: height,
                                  age: age,
                                  weight: weight,
                                ),
                              ),
                            );
                          },
                          style: ButtonStyle(
                            shape: WidgetStateProperty.all(
                              RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                            backgroundColor: WidgetStateProperty.all(
                              AppColors.primary,
                            ),
                          ),
                          child: Text(
                            "CALCULAR",
                            style: TextStyles.bodyText.copyWith(
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
