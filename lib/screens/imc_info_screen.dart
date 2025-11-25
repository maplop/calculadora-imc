import 'package:flutter/material.dart';
import 'package:imc_calculator/core/app_colors.dart';
import 'package:imc_calculator/core/utils/imc_calculator.dart';

class ImcInfoScreen extends StatelessWidget {
  final String gender;
  final double height;
  final int age;
  final int weight;

  const ImcInfoScreen({
    super.key,
    required this.gender,
    required this.height,
    required this.age,
    required this.weight,
  });

  @override
  Widget build(BuildContext context) {
    final result = calculateImc(height, weight);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          "Tus Resultados",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: AppColors.primary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SizedBox(
          width: double.infinity,
          child: ListView(
            children: [
              Text(
                "Tu Resultado",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                  color: AppColors.secondary,
                ),
              ),
              Text(
                "Análisis de tu Índice de Masa Corporal",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: AppColors.secondary.withValues(alpha: 0.5),
                ),
              ),
              SizedBox(height: 18),
              PersonalInformation(
                gender: gender,
                weight: weight,
                height: height,
                age: age,
              ),
              SizedBox(height: 18),
              ImcData(
                bmi: result.bmi,
                category: result.category,
                message: result.message,
              ),
              SizedBox(height: 18),
              ImcCategoriesList(activeCategory: result.category),
            ],
          ),
        ),
      ),
    );
  }
}

class ImcCategoriesList extends StatelessWidget {
  final String activeCategory;

  const ImcCategoriesList({super.key, required this.activeCategory});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.secondary.withValues(alpha: 0.2),
            blurRadius: 6,
            offset: Offset(0, 3),
          ),
        ],
      ),
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Categorías de IMC",
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w700,
              color: AppColors.secondary,
            ),
          ),
          SizedBox(height: 16),

          Column(
            children: bmiCategories.map((cat) {
              final bool isActive = cat.name == activeCategory;

              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: CategoryItem(
                  dotColor: cat.color,
                  title: cat.name,
                  range: cat.range,
                  borderColor: isActive ? AppColors.primary : Color(0XFFE5DDD0),
                  backgroundColor: isActive
                      ? AppColors.primary.withValues(alpha: 0.05)
                      : Color(0XFFFBF9F5),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

class CategoryItem extends StatelessWidget {
  final Color dotColor;
  final String title;
  final String range;
  final Color backgroundColor;
  final Color borderColor;

  const CategoryItem({
    super.key,
    required this.dotColor,
    required this.title,
    required this.range,
    required this.backgroundColor,
    required this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: backgroundColor,
        border: Border.all(width: 2, color: borderColor),
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.all(20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 16,
                height: 16,
                decoration: BoxDecoration(
                  color: dotColor,
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 12),
              Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.secondary,
                ),
              ),
            ],
          ),
          Text(
            range,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Colors.black54,
            ),
          ),
        ],
      ),
    );
  }
}

class ImcData extends StatelessWidget {
  final double bmi;
  final String category;
  final String message;

  const ImcData({
    super.key,
    required this.bmi,
    required this.category,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.secondary.withValues(alpha: 0.2),
            blurRadius: 6,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.only(
          top: 32,
          right: 16,
          bottom: 32,
          left: 16,
        ),
        child: Column(
          children: [
            Column(
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.background,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(
                      top: 6,
                      right: 16,
                      bottom: 6,
                      left: 16,
                    ),
                    child: Text(
                      "TU IMC",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: AppColors.secondary,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  bmi.toString(),
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 52,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  category,
                  style: TextStyle(
                    color: AppColors.background,
                    fontSize: 32,
                    fontWeight: FontWeight.w700,
                    height: 1,
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(top: 16, bottom: 16),
              child: Divider(color: AppColors.background),
            ),
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w500,
                height: 1.3,
                color: AppColors.background,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class PersonalInformation extends StatelessWidget {
  final String gender;
  final int weight;
  final double height;
  final int age;

  const PersonalInformation({
    super.key,
    required this.gender,
    required this.weight,
    required this.height,
    required this.age,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.secondary.withValues(alpha: 0.2),
            blurRadius: 6,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.only(
          top: 32,
          right: 16,
          bottom: 32,
          left: 16,
        ),
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    color: AppColors.background,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Icon(Icons.man, color: AppColors.primary, size: 64),
                  ),
                ),
                SizedBox(width: 26),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Información Personal".toUpperCase(),
                        style: TextStyle(
                          color: Colors.black38,
                          fontWeight: FontWeight.w500,
                        ),
                        softWrap: true, // ← no es obligatorio, pero ayuda
                        overflow: TextOverflow.visible,
                      ),
                      Text(
                        gender,
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          color: AppColors.secondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(top: 16, bottom: 16),
              child: Divider(),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  children: [
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        color: AppColors.background,
                        borderRadius: BorderRadius.circular(22),
                      ),
                      child: Icon(
                        Icons.balance,
                        size: 32,
                        color: AppColors.primary,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      weight.toString(),
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        color: AppColors.secondary,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      "kg",
                      style: TextStyle(fontSize: 18, color: Colors.black45),
                    ),
                  ],
                ),
                Column(
                  children: [
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        color: AppColors.background,
                        borderRadius: BorderRadius.circular(22),
                      ),
                      child: Icon(
                        Icons.height,
                        size: 40,
                        color: AppColors.primary,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      height.toStringAsFixed(0),
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        color: AppColors.secondary,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      "cm",
                      style: TextStyle(fontSize: 18, color: Colors.black45),
                    ),
                  ],
                ),
                Column(
                  children: [
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        color: AppColors.background,
                        borderRadius: BorderRadius.circular(22),
                      ),
                      child: Icon(
                        Icons.calendar_month,
                        size: 32,
                        color: AppColors.primary,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      age.toString(),
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        color: AppColors.secondary,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      "años",
                      style: TextStyle(fontSize: 18, color: Colors.black45),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
