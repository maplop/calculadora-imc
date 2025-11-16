import 'package:flutter/material.dart';
import 'package:imc_calculator/core/app_colors.dart';
import 'package:imc_calculator/core/text_styles.dart';

class GenderSelector extends StatefulWidget {
  final String text;
  final IconData icon;
  final String? selectedGender;
  final Function() onChangeGender;

  const GenderSelector({
    super.key,
    required this.text,
    required this.icon,
    required this.selectedGender,
    required this.onChangeGender,
  });

  @override
  State<GenderSelector> createState() => _GenderSelectorState();
}

class _GenderSelectorState extends State<GenderSelector> {
  @override
  Widget build(BuildContext context) {
    final bool isSelected = widget.selectedGender == widget.text;

    return GestureDetector(
      onTap: () {
        widget.onChangeGender();
      },
      child: AnimatedScale(
        scale: isSelected ? 1.05 : 1.0,
        duration: Duration(milliseconds: 200),
        curve: Curves.easeOut,
        child: Container(
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primary : Colors.white,
            border: !isSelected
                ? Border.all(color: Color(0XFFE5DDD0), width: 2)
                : null,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.only(top: 16, bottom: 16),
            child: Column(
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: isSelected ? Color(0xFFFCC169) : Color(0XFFFFE0B2),
                    shape: BoxShape.circle,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Icon(
                      widget.icon,
                      color: isSelected ? Colors.white : AppColors.primary,
                      size: 64,
                    ),
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  widget.text.toUpperCase(),
                  style: TextStyles.bodyText.copyWith(
                    color: isSelected ? Colors.white : AppColors.secondary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
