import 'package:flutter/material.dart';
import '../data/dummy_data.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_radius.dart';
import '../theme/app_text_styles.dart';

class AppHeader extends StatelessWidget {
  final VoidCallback? onSignOut;

  const AppHeader({super.key, this.onSignOut});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.surface,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.extraLarge,
        vertical: AppSpacing.medium,
      ),
      child: Row(
        children: [
          // Logo & Location
          Container(
            width: 36,
            height: 36,
            decoration: const BoxDecoration(
              color: AppColors.primary,
              borderRadius: AppRadius.smallRadius,
            ),
            child: const Icon(
              Icons.article_outlined,
              color: Colors.white,
              size: 20,
            ),
          ),
          const SizedBox(width: AppSpacing.medium),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                DummyData.receptionTitle,
                style: AppTextStyles.cardHeading,
              ),
              Text(
                DummyData.deskLocation,
                style: AppTextStyles.caption,
              ),
            ],
          ),

          const Spacer(),

          // Center Time & Date
          Row(
            children: [
              const Text(
                DummyData.currentTime,
                style: AppTextStyles.sectionTitle,
              ),
              const SizedBox(width: AppSpacing.semiMedium),
              const Text(
                DummyData.currentDate,
                style: AppTextStyles.subtitle,
              ),
              const SizedBox(width: AppSpacing.regular),
              Container(
                height: 20,
                width: 1,
                color: AppColors.border,
              ),
              const SizedBox(width: AppSpacing.regular),
              Row(
                children: [
                  Container(
                    width: 7,
                    height: 7,
                    decoration: const BoxDecoration(
                      color: AppColors.primary,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.xxs),
                  const Text(
                    'Online',
                    style: AppTextStyles.link,
                  ),
                ],
              ),
            ],
          ),

          const Spacer(),

          // Right Controls (Language, User Info, Sign Out)
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.mediumLarge,
                  vertical: AppSpacing.xxs,
                ),
                decoration: BoxDecoration(
                  color: AppColors.background,
                  borderRadius: AppRadius.xsRadius,
                  border: Border.all(color: AppColors.border),
                ),
                child: const Text(
                  DummyData.languageText,
                  style: TextStyle(
                    color: AppColors.textDark,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.regular),
              Row(
                children: [
                  CircleAvatar(
                    radius: AppSpacing.regular,
                    backgroundColor: AppColors.navy,
                    child: Text(
                      DummyData.currentStaff.initials,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.semiMedium),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        DummyData.currentStaff.name,
                        style: const TextStyle(
                          color: AppColors.textDark,
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        DummyData.currentStaff.shift,
                        style: AppTextStyles.smallCaption,
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(width: AppSpacing.large),
              TextButton(
                onPressed: onSignOut,
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: Text(
                  'Sign out',
                  style: AppTextStyles.link.copyWith(
                    decoration: TextDecoration.underline,
                    decorationColor: AppColors.primary,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
