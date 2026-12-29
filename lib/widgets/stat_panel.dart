import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class StatPanel extends StatelessWidget {
  final int insideNow;
  final int cardsAtDesk;
  final int overstays;
  final VoidCallback? onExport;

  const StatPanel({
    super.key,
    required this.insideNow,
    required this.cardsAtDesk,
    required this.overstays,
    this.onExport,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Inside now
        _buildItem(
          label: 'Inside now',
          value: '$insideNow',
          valueColor: AppColors.primary,
        ),
        const SizedBox(width: 48),

        // Available cards
        _buildItem(
          label: 'Available cards',
          value: '$cardsAtDesk',
          valueColor: AppColors.primary,
        ),
        const SizedBox(width: 48),

        // Overstays
        _buildItem(
          label: 'Overstays',
          value: '$overstays',
          valueColor: AppColors.warning,
        ),

        const Spacer(),

        // Export visitor list button
        OutlinedButton.icon(
          onPressed: onExport ?? () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Exporting visitor list...'),
                duration: Duration(seconds: 2),
              ),
            );
          },
          style: OutlinedButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            side: const BorderSide(color: AppColors.border),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            backgroundColor: AppColors.surface,
          ),
          icon: const Icon(
            Icons.file_download_outlined,
            size: 18,
            color: AppColors.primary,
          ),
          label: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Export visitor list',
                style: TextStyle(
                  color: AppColors.textDark,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(width: 4),
              Icon(
                Icons.keyboard_arrow_down,
                size: 18,
                color: AppColors.textDark,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildItem({
    required String label,
    required String value,
    required Color valueColor,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: AppColors.textGrey,
            fontSize: 13,
            fontWeight: FontWeight.w400,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            color: valueColor,
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
