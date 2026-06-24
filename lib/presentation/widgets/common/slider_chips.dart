import 'package:flutter/material.dart';
import 'package:information_app/core/constants/app_spacing.dart';
import 'package:information_app/core/theme/app_colors.dart';
import 'package:information_app/core/theme/app_text_styles.dart';

/// Lista horizontal de chips para filtros o categorías
class SliderChips extends StatelessWidget {
  const SliderChips({
    super.key,
    required this.labels,
  });

  final List<String> labels;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        physics: const ScrollPhysics(),
        itemCount: labels.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(right: AppSpacing.sm),
            child: Chip(
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              visualDensity: const VisualDensity(horizontal: 0, vertical: -4),
              side: const BorderSide(color: AppColors.chipBorder),
              backgroundColor: AppColors.chipBackground,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppSpacing.xxl),
              ),
              label: Text(labels[index], style: AppTextStyles.chipLabel),
            ),
          );
        },
      ),
    );
  }
}
