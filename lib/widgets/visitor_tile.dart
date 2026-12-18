import 'package:flutter/material.dart';
import '../models/visitor.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_radius.dart';
import '../theme/app_text_styles.dart';

class VisitorTile extends StatelessWidget {
  final Visitor visitor;

  const VisitorTile({super.key, required this.visitor});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: AppSpacing.medium,
        horizontal: AppSpacing.regular,
      ),
      child: Row(
        children: [
          // Initials Avatar
          CircleAvatar(
            radius: AppSpacing.large,
            backgroundColor: AppColors.primaryLight,
            child: Text(
              visitor.initials,
              style: AppTextStyles.link,
            ),
          ),
          const SizedBox(width: AppSpacing.mediumLarge),

          // Visitor Details (Name & Subtitle)
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  visitor.name,
                  style: AppTextStyles.cardTitle,
                ),
                const SizedBox(height: 3),
                Text(
                  '${visitor.company} · ${visitor.hostName} · ${visitor.floor}',
                  style: AppTextStyles.caption,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.medium),

          // Neat Right Side Layout (Badge + Check-in Info)
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisSize: MainAxisSize.min,
            children: [
              // Duration Pill Badge
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.semiMedium,
                  vertical: AppSpacing.xs,
                ),
                decoration: BoxDecoration(
                  color: visitor.isOverstay
                      ? AppColors.warningLight
                      : AppColors.primaryLight,
                  borderRadius: AppRadius.regularRadius,
                ),
                child: Text(
                  visitor.duration,
                  style: TextStyle(
                    color: visitor.isOverstay
                        ? AppColors.warning
                        : AppColors.primary,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.xs),

              // Check-in Time & Badge Number
              Text(
                'In ${visitor.checkInTime} · ${visitor.badgeNumber}',
                style: AppTextStyles.smallCaption,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
