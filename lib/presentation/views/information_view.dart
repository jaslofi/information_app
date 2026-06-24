import 'package:flutter/material.dart';
import 'package:information_app/core/constants/app_spacing.dart';
import 'package:information_app/core/theme/app_colors.dart';
import 'package:information_app/core/theme/app_text_styles.dart';
import 'package:information_app/presentation/widgets/common/information_card.dart';
import 'package:information_app/presentation/widgets/common/slider_chips.dart';

/// Vista principal que muestra ofertas anticipadas de préstamos
class InformationView extends StatelessWidget {
  const InformationView({super.key});

  @override
  Widget build(BuildContext context) {
    return  Padding(
        padding: const EdgeInsets.all(AppSpacing.sm),
        child: Column(
          children: [
            const SizedBox(height: AppSpacing.md),
            _buildHeader(),
            const SizedBox(height: AppSpacing.md),
            const SliderChips(
              labels: [
                'Todos',
                'Monto Alto',
                'Tasa Baja',
                'Plazo Corto',
                'Plazo Largo',
                'Recientes',
                'Próximos a Vencer',
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            const InformationCard(),
          ],
        ),
    );
  }

  /// Construye el header azul con título y filtros
  Widget _buildHeader() {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(AppSpacing.md),
          topRight: Radius.circular(AppSpacing.md),
        ),
      ),
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text('Ofertas Anticipadas', style: AppTextStyles.headerTitle),
              Text(
                'INI0526 - 200 registros',
                style: AppTextStyles.headerSubtitle,
              ),
            ],
          ),
          const Spacer(),
          const Icon(Icons.tune, color: Colors.white),
        ],
      ),
    );
  }
}
