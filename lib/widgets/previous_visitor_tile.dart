import 'package:flutter/material.dart';
import '../models/previous_visitor.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_radius.dart';
import '../theme/app_text_styles.dart';

/// Clean, professional list tile component for displaying previous visitors.
/// Matches existing app theme styling and tablet-oriented ergonomics.
class PreviousVisitorTile extends StatelessWidget {
  final PreviousVisitor visitor;
  final ValueChanged<PreviousVisitor>? onTap;

  const PreviousVisitorTile({
    super.key,
    required this.visitor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap != null ? () => onTap!(visitor) : null,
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
              radius: AppSpacing.large, // 20.0
              backgroundColor: AppColors.primaryLight,
              child: Text(
                visitor.initials,
                style: AppTextStyles.link,
              ),
            ),
            const SizedBox(width: AppSpacing.mediumLarge),

            // Visitor Details (Name & Optional Company)
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    visitor.fullName,
                    style: AppTextStyles.cardTitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (visitor.hasCompany) ...[
                    const SizedBox(height: 3),
                    Text(
                      visitor.company!,
                      style: AppTextStyles.caption,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.medium),

            // Last Visit Date & Subtle Navigation Arrow
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.semiMedium,
                    vertical: AppSpacing.xs,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceSubtle,
                    borderRadius: AppRadius.regularRadius,
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.calendar_today_outlined,
                        size: 11,
                        color: AppColors.textGrey,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        visitor.formattedLastVisitDate,
                        style: AppTextStyles.caption.copyWith(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textDark,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: AppSpacing.small),
                const Icon(
                  Icons.chevron_right,
                  color: AppColors.textGrey,
                  size: 20,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
