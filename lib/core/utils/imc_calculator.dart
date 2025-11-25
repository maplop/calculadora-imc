import 'package:flutter/material.dart';

class ImcResult {
  final double bmi;
  final String category;
  final String message;

  ImcResult({required this.bmi, required this.category, required this.message});
}

class ImcCategory {
  final String name;
  final String range;
  final Color color;

  ImcCategory({required this.name, required this.range, required this.color});
}

final List<ImcCategory> bmiCategories = [
  ImcCategory(name: "Bajo Peso", range: "< 18.5", color: Colors.blue),
  ImcCategory(name: "Saludable", range: "18.5 - 24.9", color: Colors.green),
  ImcCategory(name: "Sobrepeso", range: "25 - 29.9", color: Colors.orange),
  ImcCategory(name: "Obesidad I", range: "30 - 34.9", color: Color(0xFFEE4714)),
  ImcCategory(
    name: "Obesidad II",
    range: "35 - 39.9",
    color: Color(0xFFD12D21),
  ),
  ImcCategory(name: "Obesidad III", range: "≥ 40", color: Color(0xFFA10202)),
];

ImcResult calculateImc(double height, int weight) {
  final heightM = height / 100;
  final bmi = weight / (heightM * heightM);
  final bmiRounded = double.parse(bmi.toStringAsFixed(1));

  String category = "";
  String message = "";

  if (bmi < 18.5) {
    category = "Bajo Peso";
    message = "Tu IMC indica bajo peso. Consulta un nutricionista.";
  } else if (bmi < 25) {
    category = "Saludable";
    message = "¡Excelente! Tu IMC está en el rango saludable.";
  } else if (bmi < 30) {
    category = "Sobrepeso";
    message = "Tu IMC indica sobrepeso. Mejora dieta y actividad física.";
  } else if (bmi < 35) {
    category = "Obesidad I";
    message = "Obesidad grado I. Recomendable consultar un profesional.";
  } else if (bmi < 40) {
    category = "Obesidad II";
    message = "Obesidad grado II. Busca asistencia médica.";
  } else {
    category = "Obesidad III";
    message = "Obesidad severa. Necesitas atención médica urgente.";
  }

  return ImcResult(bmi: bmiRounded, category: category, message: message);
}
