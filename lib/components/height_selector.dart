import 'package:flutter/material.dart';
import 'package:imc_calculator/core/app_colors.dart';
import 'package:imc_calculator/core/text_styles.dart';

class HeightSelector extends StatefulWidget {
  final double height;
  final Function(double) onChangeHeight;

  const HeightSelector({
    super.key,
    required this.height,
    required this.onChangeHeight,
  });

  @override
  State<HeightSelector> createState() => _HeightSelectorState();
}

class _HeightSelectorState extends State<HeightSelector> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(width: 2, color: Color(0XFFE5DDD0)),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.only(top: 16, bottom: 16),
        child: Column(
          children: [
            Text(
              "Altura".toUpperCase(),
              style: TextStyle(
                fontSize: 20,
                color: AppColors.primary,
                fontWeight: FontWeight.w900,
              ),
            ),
            SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  widget.height.toStringAsFixed(0),
                  style: TextStyles.bodyText.copyWith(
                    fontSize: 36,
                    height: 1,
                    color: AppColors.secondary,
                  ),
                ),
                SizedBox(width: 8),
                Text(
                  "cm",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w500,
                    color: AppColors.secondary.withValues(alpha: 0.5),
                  ),
                ),
              ],
            ),
            Slider(
              value: widget.height,
              onChanged: (value) {
                widget.onChangeHeight(value);
              },
              min: 100,
              max: 250,
              divisions: 150,
              activeColor: AppColors.secondary,
            ),
          ],
        ),
      ),
    );
  }
}
