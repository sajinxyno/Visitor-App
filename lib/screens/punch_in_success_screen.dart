import 'package:flutter/material.dart';
import '../data/dummy_data.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_radius.dart';
import '../theme/app_text_styles.dart';
import '../widgets/screen_header.dart';
import '../widgets/step_indicator.dart';

class PunchInSuccessScreen extends StatelessWidget {
  const PunchInSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          // Screen Header
          ScreenHeader(
            title: 'Punch In',
            subtitle: DummyData.deskLocation,
            time: DummyData.punchInSuccessTime,
            middle: const StepIndicator(
              steps: DummyData.punchInSteps,
              currentStep: 1, // Step 2 active / completed
            ),
            onBackPressed: () {
              if (Navigator.canPop(context)) {
                Navigator.pop(context);
              }
            },
          ),

          // Main Layout Body
          Expanded(
            child: Padding(
              padding: AppSpacing.paddingScreen,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Left Summary Card
                  Expanded(
                    flex: 65,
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
                          // Header: Checkmark Icon & Confirmation Title (Neatly formatted, no overlap)
                          _buildHeaderTitleRow(),

                          const SizedBox(height: AppSpacing.extraLarge),

                          // 3 Summary Cards Row (Visiting, Directions, Card Access)
                          _buildSummaryCardsRow(),

                          const SizedBox(height: AppSpacing.extraLarge),

                          // Activity Logs Checklist
                          Expanded(
                            child: SingleChildScrollView(
                              child: _buildActivityLogsList(),
                            ),
                          ),

                          const SizedBox(height: AppSpacing.regular),

                          // Bottom Action Bar
                          _buildBottomActionBar(context),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(width: AppSpacing.large),

                  // Right Side: Card Issued & Visitor Badge
                  Expanded(
                    flex: 35,
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          _buildCardIssuedCard(),
                          const SizedBox(height: AppSpacing.regular),
                          _buildVisitorBadgeCard(),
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

  /// Header Title with big checkmark icon
  Widget _buildHeaderTitleRow() {
    return Row(
      children: [
        Container(
          width: 56,
          height: 56,
          decoration: const BoxDecoration(
            color: AppColors.primary,
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: const Icon(
            Icons.check,
            color: Colors.white,
            size: 32,
          ),
        ),
        const SizedBox(width: AppSpacing.regular),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                DummyData.punchInSuccessTitle,
                style: AppTextStyles.screenTitle,
              ),
              SizedBox(height: AppSpacing.xs),
              Text(
                DummyData.punchInSuccessSubtitle,
                style: AppTextStyles.inputText,
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// 3 Summary Cards (Visiting, Directions, Card access)
  Widget _buildSummaryCardsRow() {
    return Row(
      children: [
        Expanded(
          child: _buildInfoBox(
            label: 'Visiting',
            title: DummyData.visitingTitle,
            subtitle: DummyData.visitingSubtitle,
          ),
        ),
        const SizedBox(width: AppSpacing.medium),
        Expanded(
          child: _buildInfoBox(
            label: 'Directions',
            title: DummyData.directionsTitle,
            subtitle: DummyData.directionsSubtitle,
          ),
        ),
        const SizedBox(width: AppSpacing.medium),
        Expanded(
          child: _buildInfoBox(
            label: 'Card access',
            title: DummyData.cardAccessTitle,
            subtitle: DummyData.cardAccessSubtitle,
          ),
        ),
      ],
    );
  }

  Widget _buildInfoBox({
    required String label,
    required String title,
    required String subtitle,
  }) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.mediumLarge),
      decoration: BoxDecoration(
        color: AppColors.surfaceSubtle,
        borderRadius: AppRadius.regularRadius,
        border: Border.all(color: AppColors.neutralLight),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: AppTextStyles.smallCaption,
          ),
          const SizedBox(height: AppSpacing.xxs),
          Text(
            title,
            style: AppTextStyles.cardTitle,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 2),
          Text(
            subtitle,
            style: AppTextStyles.caption,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  /// Checklist of 4 automatic logs
  Widget _buildActivityLogsList() {
    final logs = DummyData.punchInLogs;

    return Column(
      children: List.generate(logs.length, (index) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: index < logs.length - 1 ? AppSpacing.mediumLarge : 0,
          ),
          child: Row(
            children: [
              Container(
                width: 22,
                height: 22,
                decoration: const BoxDecoration(
                  color: AppColors.primaryLight,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: const Icon(
                  Icons.check,
                  color: AppColors.primary,
                  size: 14,
                ),
              ),
              const SizedBox(width: AppSpacing.medium),
              Expanded(
                child: Text(
                  logs[index],
                  style: AppTextStyles.body,
                ),
              ),
              const SizedBox(width: AppSpacing.medium),
              const Text(
                DummyData.punchInSuccessTime,
                style: AppTextStyles.caption,
              ),
            ],
          ),
        );
      }),
    );
  }

  /// Bottom action bar with countdown text & buttons
  Widget _buildBottomActionBar(BuildContext context) {
    return Row(
      children: [
        const Flexible(
          child: Text(
            DummyData.backToHomeCountdownText,
            style: AppTextStyles.subtitle,
            overflow: TextOverflow.ellipsis,
          ),
        ),

        const SizedBox(width: AppSpacing.medium),

        // Done Button
        OutlinedButton(
          onPressed: () {
            if (Navigator.canPop(context)) {
              Navigator.pop(context);
            }
          },
          style: OutlinedButton.styleFrom(
            backgroundColor: Colors.white,
            side: const BorderSide(color: AppColors.border, width: 1.5),
            shape: const RoundedRectangleBorder(
              borderRadius: AppRadius.mediumRadius,
            ),
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.large,
              vertical: AppSpacing.medium,
            ),
          ),
          child: const Text(
            DummyData.doneButtonText,
            style: AppTextStyles.secondaryButton,
          ),
        ),

        const SizedBox(width: AppSpacing.medium),

        // Punch in next visitor Button
        ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            elevation: 0,
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.large,
              vertical: AppSpacing.medium,
            ),
            shape: const RoundedRectangleBorder(
              borderRadius: AppRadius.mediumRadius,
            ),
          ),
          child: const Text(
            DummyData.punchInNextVisitorButtonText,
            style: AppTextStyles.primaryButton,
          ),
        ),
      ],
    );
  }

  /// Right Card 1: Card Issued
  Widget _buildCardIssuedCard() {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.large),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppRadius.largeRadius,
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            DummyData.cardIssuedTitle,
            style: TextStyle(
              color: AppColors.textDark,
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: AppSpacing.mediumLarge),

          // Physical / Digital Access Card Box
          Container(
            height: 170,
            padding: const EdgeInsets.all(AppSpacing.large),
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: AppRadius.semiLargeRadius,
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'VISITOR',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.2,
                      ),
                    ),
                    Icon(
                      Icons.wifi,
                      color: Colors.white70,
                      size: 18,
                    ),
                  ],
                ),
                Spacer(),
                Text(
                  DummyData.cardIssuedNumber,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Spacer(),
                Text(
                  'Return at Punch Out',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.mediumLarge),

          const Text(
            DummyData.cardIssuedInstructions,
            style: TextStyle(
              color: AppColors.textGrey,
              fontSize: 13,
              height: 1.4,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  /// Right Card 2: Visitor Badge
  Widget _buildVisitorBadgeCard() {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.large),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppRadius.largeRadius,
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            DummyData.visitorBadgeTitle,
            style: TextStyle(
              color: AppColors.textDark,
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          const Text(
            DummyData.visitorBadgeSubtitle,
            style: AppTextStyles.caption,
          ),
          const SizedBox(height: AppSpacing.regular),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                backgroundColor: Colors.white,
                side: const BorderSide(color: AppColors.border, width: 1.5),
                shape: const RoundedRectangleBorder(
                  borderRadius: AppRadius.mediumRadius,
                ),
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.medium),
              ),
              child: const Text(
                DummyData.printAgainButtonText,
                style: AppTextStyles.secondaryButton,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
