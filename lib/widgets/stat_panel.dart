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
    return LayoutBuilder(
      builder: (context, constraints) {
        final isSmall = constraints.maxWidth < 600;
        final spacing = isSmall ? 16.0 : 32.0;

        return Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    // Inside now
                    _buildItem(
                      label: 'Inside now',
                      value: '$insideNow',
                      valueColor: AppColors.primary,
                    ),
                    SizedBox(width: spacing),

                    // Available cards
                    _buildItem(
                      label: 'Available cards',
                      value: '$cardsAtDesk',
                      valueColor: AppColors.primary,
                    ),
                    SizedBox(width: spacing),

                    // Overstays
                    _buildItem(
                      label: 'Overstays',
                      value: '$overstays',
                      valueColor: AppColors.warning,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 12),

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
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                side: const BorderSide(color: AppColors.border),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                backgroundColor: AppColors.surface,
              ),
              icon: const Icon(
                Icons.file_download_outlined,
                size: 16,
                color: AppColors.primary,
              ),
              label: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    isSmall ? 'Export' : 'Export visitor list',
                    style: const TextStyle(
                      color: AppColors.textDark,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(width: 2),
                  const Icon(
                    Icons.keyboard_arrow_down,
                    size: 16,
                    color: AppColors.textDark,
                  ),
                ],
              ),
            ),
          ],
        );
      },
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
