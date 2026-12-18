import 'package:flutter/material.dart';
import '../models/automatic_check.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_radius.dart';
import '../theme/app_text_styles.dart';

class AutomaticChecksCard extends StatelessWidget {
  final String title;
  final List<AutomaticCheck> checks;

  const AutomaticChecksCard({
    super.key,
    required this.title,
    required this.checks,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppSpacing.paddingScreen,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppRadius.largeRadius,
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            title,
            style: AppTextStyles.cardHeading,
          ),
          const SizedBox(height: AppSpacing.large),
          ...checks.map((check) => _buildCheckRow(check)),
        ],
      ),
    );
  }

  Widget _buildCheckRow(AutomaticCheck check) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.large),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: AppSpacing.extraLarge,
            height: AppSpacing.extraLarge,
            decoration: const BoxDecoration(
              color: AppColors.neutralLight,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Container(
              width: AppSpacing.xxs,
              height: AppSpacing.xxs,
              decoration: const BoxDecoration(
                color: AppColors.textGrey,
                shape: BoxShape.circle,
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.mediumLarge),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  check.title,
                  style: AppTextStyles.cardTitle,
                ),
                if (check.subtitle != null && check.subtitle!.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Text(
                    check.subtitle!,
                    style: AppTextStyles.subtitle,
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
