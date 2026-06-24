import 'package:flutter/material.dart';
import 'app_colors.dart';

/// Estilos de texto reutilizables para toda la aplicación
class AppTextStyles {
  AppTextStyles._(); // Constructor privado para prevenir instanciación

  // Header styles
  static const headerTitle = TextStyle(
    color: Colors.white,
    fontSize: 16,
    fontWeight: FontWeight.bold,
  );

  static const headerSubtitle = TextStyle(color: AppColors.subtitle);

  // Card styles
  static const cardTitle = TextStyle(
    color: AppColors.textPrimary,
    fontWeight: FontWeight.w700,
  );

  static const cardSubtitle = TextStyle(color: AppColors.textSecondary);

  // Description card styles
  static const descriptionTitle = TextStyle(
    fontSize: 12,
    color: AppColors.textSecondary,
    fontWeight: FontWeight.w600,
  );

  static const descriptionValue = TextStyle(
    fontSize: 14,
    color: AppColors.primary,
    fontWeight: FontWeight.w700,
  );

  // Chip styles
  static const chipLabel = TextStyle(
    color: AppColors.primaryLight,
    fontSize: 12,
  );

  static const priorityChipLabel = TextStyle(
    color: AppColors.successDark,
    fontWeight: FontWeight.bold,
    fontSize: 12,
  );
}
