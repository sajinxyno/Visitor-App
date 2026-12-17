import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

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
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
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
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: AppColors.textGrey,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 4),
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
