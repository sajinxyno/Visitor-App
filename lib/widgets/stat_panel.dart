import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_radius.dart';
import '../theme/app_text_styles.dart';

class StatPanel extends StatelessWidget {
  final int insideNow;
  final int cardsAtDesk;
  final int overstays;

  const StatPanel({
    super.key,
    required this.insideNow,
    required this.cardsAtDesk,
    required this.overstays,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.large,
        vertical: AppSpacing.regular,
      ),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppRadius.regularRadius,
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Expanded(
            child: _buildItem(
              label: 'Inside now',
              value: '$insideNow',
              valueColor: AppColors.primary,
            ),
          ),
          Container(height: 36, width: 1, color: AppColors.border),
          Expanded(
            child: _buildItem(
              label: 'Cards at this desk',
              value: '$cardsAtDesk',
              valueColor: AppColors.textDark,
            ),
          ),
          Container(height: 36, width: 1, color: AppColors.border),
          Expanded(
            child: _buildItem(
              label: 'Overstays',
              value: '$overstays',
              valueColor: AppColors.warning,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildItem({
    required String label,
    required String value,
    required Color valueColor,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.medium),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: AppTextStyles.caption,
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            value,
            style: TextStyle(
              color: valueColor,
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
