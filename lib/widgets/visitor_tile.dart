import 'package:flutter/material.dart';
import '../models/visitor_visit.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_radius.dart';
import '../theme/app_text_styles.dart';

class VisitorTile extends StatelessWidget {
  final VisitorVisit visitor;
  final VoidCallback? onTap;

  const VisitorTile({
    super.key,
    required this.visitor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: AppRadius.smallRadius,
      child: Padding(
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
              visitor.visitorName,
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
                  visitor.visitorName,
                  style: AppTextStyles.cardTitle,
                ),
                const SizedBox(height: 3),
                Text(
                  '${visitor.visitorCompany} · ${visitor.hostName} · ${visitor.floor}',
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
                  color: visitor.overstay
                      ? AppColors.warningLight
                      : AppColors.primaryLight,
                  borderRadius: AppRadius.regularRadius,
                ),
                child: Text(
                  visitor.expectedOutTime ?? 'Inside',
                  style: TextStyle(
                    color: visitor.overstay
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
                'In ${visitor.punchInTime} · ${visitor.cardNumber}',
                style: AppTextStyles.smallCaption,
              ),
            ],
          ),
        ],
        ),
      ),
    );
  }
}
