import 'package:flutter/material.dart';
import '../data/dummy_data.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_radius.dart';
import '../theme/app_text_styles.dart';

class WatchlistStopScreen extends StatelessWidget {
  const WatchlistStopScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          // Red Header Bar (No back button, custom shield icon & alert title)
          _buildRedHeader(),

          // Main Body Content
          Expanded(
            child: Padding(
              padding: AppSpacing.paddingScreen,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Left Card (Main Alert & Actions)
                  Expanded(
                    flex: 62,
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: AppRadius.largeRadius,
                        border: Border.all(color: AppColors.border),
                      ),
                      padding: const EdgeInsets.all(AppSpacing.extraLarge),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Title & Subtitle
                          const Text(
                            DummyData.watchlistMainTitle,
                            style: TextStyle(
                              color: AppColors.textDark,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.xxs),
                          const Text(
                            DummyData.watchlistAlertSubtitle,
                            style: AppTextStyles.subtitle,
                          ),
                          const SizedBox(height: AppSpacing.large),

                          // "What to do now" Banner Box
                          Expanded(
                            child: SingleChildScrollView(
                              child: _buildInstructionsBox(),
                            ),
                          ),

                          const SizedBox(height: AppSpacing.large),

                          // Bottom Call Buttons Row
                          _buildActionButtons(),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(width: AppSpacing.large),

                  // Right Card (Person Info & Reason)
                  Expanded(
                    flex: 38,
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: AppRadius.largeRadius,
                        border: Border.all(color: AppColors.border),
                      ),
                      padding: const EdgeInsets.all(AppSpacing.extraLarge),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: SingleChildScrollView(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Person at the desk header
                                  const Text(
                                    DummyData.personAtDeskTitle,
                                    style: TextStyle(
                                      color: AppColors.textGrey,
                                      fontSize: 13,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: AppSpacing.regular),

                                  // Live Photo & Person Details
                                  _buildPersonInfoRow(),

                                  const SizedBox(height: AppSpacing.extraLarge),
                                  const Divider(
                                    color: AppColors.border,
                                    height: 1,
                                  ),
                                  const SizedBox(height: AppSpacing.extraLarge),

                                  // Why this stopped
                                  const Text(
                                    DummyData.whyThisStoppedTitle,
                                    style: TextStyle(
                                      color: AppColors.textDark,
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: AppSpacing.small),
                                  const Text(
                                    DummyData.whyThisStoppedDesc,
                                    style: TextStyle(
                                      color: AppColors.textDark,
                                      fontSize: 13,
                                      height: 1.4,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),

                          const SizedBox(height: AppSpacing.regular),

                          // Auto Update Status Notice Banner
                          _buildAutoUpdateNotice(),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Red Top Header Bar with shield icon, alert text, location & time (No back button)
  Widget _buildRedHeader() {
    return Container(
      color: AppColors.danger,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.extraLarge,
        vertical: AppSpacing.mediumLarge,
      ),
      child: const Row(
        children: [
          Icon(
            Icons.shield_outlined,
            color: Colors.white,
            size: 24,
          ),
          SizedBox(width: AppSpacing.medium),
          Text(
            DummyData.watchlistHeaderTitle,
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          Spacer(),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Row(
                children: [
                  Text(
                    DummyData.deskLocation,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(width: AppSpacing.small),
                  Text(
                    '·',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(width: AppSpacing.small),
                  Text(
                    DummyData.watchlistHeaderTime,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// Light pink instructions box ("What to do now")
  Widget _buildInstructionsBox() {
    final instructions = DummyData.watchlistInstructions;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.large),
      decoration: BoxDecoration(
        color: AppColors.dangerSoft,
        borderRadius: AppRadius.semiLargeRadius,
        border: Border.all(
          color: AppColors.dangerBorder.withValues(alpha: 0.5),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'What to do now',
            style: TextStyle(
              color: AppColors.danger,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: AppSpacing.regular),
          ...List.generate(instructions.length, (index) {
            return Padding(
              padding: EdgeInsets.only(
                bottom: index < instructions.length - 1 ? AppSpacing.mediumLarge : 0,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 22,
                    height: 22,
                    decoration: const BoxDecoration(
                      color: Color(0xFFFEE2E2),
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      '${index + 1}',
                      style: const TextStyle(
                        color: AppColors.danger,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.medium),
                  Expanded(
                    child: Text(
                      instructions[index],
                      style: const TextStyle(
                        color: AppColors.textDark,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        height: 1.3,
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  /// Call Supervisor & Call Security Buttons
  Widget _buildActionButtons() {
    return Row(
      children: [
        // Outlined Call Supervisor Button
        Expanded(
          child: Container(
            height: 60,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: AppRadius.mediumRadius,
              border: Border.all(color: AppColors.border, width: 1.5),
            ),
            child: InkWell(
              onTap: () {},
              borderRadius: AppRadius.mediumRadius,
              child: const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Call supervisor · ext.',
                    style: TextStyle(
                      color: AppColors.textDark,
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    '1100',
                    style: TextStyle(
                      color: AppColors.textDark,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

        const SizedBox(width: AppSpacing.regular),

        // Solid Red Call Security Button
        Expanded(
          child: Container(
            height: 60,
            decoration: BoxDecoration(
              color: AppColors.danger,
              borderRadius: AppRadius.mediumRadius,
            ),
            child: InkWell(
              onTap: () {},
              borderRadius: AppRadius.mediumRadius,
              child: const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Call security now · ext.',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    '1999',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  /// Live Photo & Person Details Row
  Widget _buildPersonInfoRow() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 90,
          height: 105,
          decoration: BoxDecoration(
            color: AppColors.neutralLight,
            borderRadius: AppRadius.regularRadius,
          ),
          alignment: Alignment.center,
          child: const Text(
            'Live photo',
            style: TextStyle(
              color: AppColors.textGrey,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.regular),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                DummyData.personAtDeskName,
                style: AppTextStyles.sectionTitle,
              ),
              SizedBox(height: AppSpacing.xs),
              Text(
                DummyData.personAtDeskQid,
                style: AppTextStyles.body,
              ),
              SizedBox(height: AppSpacing.xs),
              Text(
                DummyData.personAtDeskHost,
                style: AppTextStyles.body,
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// Bottom Notice Banner
  Widget _buildAutoUpdateNotice() {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.regular,
        vertical: AppSpacing.mediumLarge,
      ),
      decoration: BoxDecoration(
        color: AppColors.surfaceSubtle,
        borderRadius: AppRadius.regularRadius,
      ),
      child: Row(
        children: [
          Container(
            width: AppSpacing.small,
            height: AppSpacing.small,
            decoration: const BoxDecoration(
              color: AppColors.warningAmber,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: AppSpacing.medium),
          const Expanded(
            child: Text(
              DummyData.autoUpdateNotice,
              style: TextStyle(
                color: AppColors.textDark,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
