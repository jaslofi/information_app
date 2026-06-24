import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:information_app/core/constants/app_spacing.dart';
import 'package:information_app/core/theme/app_colors.dart';
import 'package:information_app/core/theme/app_text_styles.dart';
import 'package:information_app/presentation/widgets/common/description_card.dart';

/// Card de información que muestra datos del cliente y oferta de préstamo
class InformationCard extends StatelessWidget {
  const InformationCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.hardEdge,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSpacing.xl),
      ),
      color: Colors.white,
      child: Column(
        children: [
          // Indicador de color superior
          Container(color: Colors.green, height: 3),

          Padding(
            padding: const EdgeInsets.all(AppSpacing.sm),
            child: Column(
              children: [
                // Header con nombre del cliente y tag de prioridad
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Jocelyn Velazquez Gomez',
                          style: AppTextStyles.cardTitle,
                        ),
                        Text(
                          '#100558511 - Suc.1',
                          style: AppTextStyles.cardSubtitle,
                        ),
                      ],
                    ),
                    const Spacer(),
                    _buildPriorityChip(),
                  ],
                ),

                const Divider(thickness: 0.4),

                // Información de monto y pagos
                Row(
                  children: const [
                    DescriptionCard(
                      title: 'MONTO A DISPONER',
                      value: '\$18,000',
                    ),
                    SizedBox(width: AppSpacing.sm),
                    DescriptionCard(title: 'MONTO ESTIMADO', value: '\$1,624'),
                  ],
                ),

                const SizedBox(height: AppSpacing.sm),

                // Información de plazo y tasa
                Row(
                  children: const [
                    DescriptionCard(
                      title: 'PLAZO SUGERIDO',
                      value: '24 quincenas',
                    ),
                    SizedBox(width: AppSpacing.sm),
                    DescriptionCard(title: 'TASA OFERTA', value: '9.33%'),
                  ],
                ),

                const Divider(thickness: 0.4),

                // Botón de navegación
                Row(
                  children: [
                    const Spacer(),
                    IconButton(
                      onPressed: () {
                        context.go('/canvas');
                      },
                      icon: const Icon(Icons.arrow_forward_ios),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Construye el chip de prioridad "Alto"
  Widget _buildPriorityChip() {
    return Chip(
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      visualDensity: const VisualDensity(horizontal: -4, vertical: -4),
      padding: const EdgeInsets.all(AppSpacing.xs),
      labelPadding: const EdgeInsets.only(right: AppSpacing.xs),
      avatar: const Icon(
        Icons.trending_up,
        color: AppColors.successDark,
        size: AppSpacing.xl,
      ),
      label: const Text('Alto', style: AppTextStyles.priorityChipLabel),
      backgroundColor: AppColors.successBackground,
      side: const BorderSide(color: AppColors.successBorder),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSpacing.xxl),
      ),
    );
  }
}
