import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_radius.dart';
import '../theme/app_text_styles.dart';

class ScreenHeader extends StatelessWidget {
  final String title;
  final String subtitle;
  final String time;
  final Widget? middle;
  final VoidCallback? onBackPressed;

  const ScreenHeader({
    super.key,
    required this.title,
    this.subtitle = 'Main lobby · Desk 1',
    this.time = '11:03',
    this.middle,
    this.onBackPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.surface,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.regular,
        vertical: AppSpacing.medium,
      ),
      child: Row(
        children: [
          // Back Button Box
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: AppRadius.smallRadius,
              border: Border.all(color: AppColors.border),
            ),
            child: IconButton(
              padding: EdgeInsets.zero,
              icon: const Icon(
                Icons.chevron_left,
                color: AppColors.textDark,
                size: 24,
              ),
              onPressed: onBackPressed ??
                  () {
                    if (Navigator.canPop(context)) {
                      Navigator.pop(context);
                    }
                  },
              tooltip: 'Back',
            ),
          ),
          const SizedBox(width: AppSpacing.mediumLarge),

          // Title
          Flexible(
            child: Text(
              title,
              style: AppTextStyles.headerTitle,
              overflow: TextOverflow.ellipsis,
            ),
          ),

          if (middle != null) ...[
            const SizedBox(width: AppSpacing.medium),
            Expanded(
              child: Center(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: middle!,
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.medium),
          ] else ...[
            const Spacer(),
          ],

          // Subtitle & Time on the right
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (subtitle.isNotEmpty) ...[
                Flexible(
                  child: Text(
                    subtitle,
                    style: AppTextStyles.subtitle,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: AppSpacing.small),
                Container(
                  width: 3,
                  height: 3,
                  decoration: const BoxDecoration(
                    color: AppColors.textGrey,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: AppSpacing.small),
              ],
              Text(
                time,
                style: const TextStyle(
                  color: AppColors.textDark,
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
