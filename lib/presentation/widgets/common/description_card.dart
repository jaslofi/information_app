import 'package:flutter/material.dart';
import 'package:information_app/core/constants/app_spacing.dart';
import 'package:information_app/core/theme/app_colors.dart';
import 'package:information_app/core/theme/app_text_styles.dart';

/// Card descriptiva que muestra un título y un valor
/// Usada para mostrar información como montos, plazos, tasas, etc.
class DescriptionCard extends StatelessWidget {
  final String title;
  final String value;

  const DescriptionCard({super.key, required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.sm),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.cardBorder),
          borderRadius: BorderRadius.circular(AppSpacing.lg),
          color: AppColors.cardBackground,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: AppTextStyles.descriptionTitle),
            Text(value, style: AppTextStyles.descriptionValue),
          ],
        ),
      ),
    );
  }
}
