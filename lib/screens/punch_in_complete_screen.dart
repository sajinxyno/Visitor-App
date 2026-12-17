import 'package:flutter/material.dart';
import '../data/dummy_data.dart';
import '../theme/app_colors.dart';
import '../widgets/screen_header.dart';
import '../widgets/step_indicator.dart';

class PunchInCompleteScreen extends StatelessWidget {
  const PunchInCompleteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          // Screen Header Bar
          ScreenHeader(
            title: 'Punch In',
            subtitle: DummyData.deskLocation,
            time: DummyData.punchInSuccessTime,
            middle: const StepIndicator(
              steps: DummyData.punchInSteps,
              currentStep: 2, // Step 3 active / completed
            ),
            onBackPressed: () {
              if (Navigator.canPop(context)) {
                Navigator.pop(context);
              }
            },
          ),

          // Main Content Layout
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Left Summary Card
                  Expanded(
                    flex: 65,
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.border),
                      ),
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Header: Checkmark Icon & Confirmation Title (Laid out neatly without text overlap)
                          _buildHeaderTitleRow(),

                          const SizedBox(height: 24),

                          // 3 Summary Cards Row (Visiting, Directions, Card Access)
                          _buildSummaryCardsRow(),

                          const SizedBox(height: 24),

                          // Activity Logs Checklist
                          Expanded(
                            child: SingleChildScrollView(
                              child: _buildActivityLogsList(),
                            ),
                          ),

                          const SizedBox(height: 16),

                          // Bottom Action Bar
                          _buildBottomActionBar(context),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(width: 20),

                  // Right Side: Card Issued & Visitor Badge Cards
                  Expanded(
                    flex: 35,
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          _buildCardIssuedCard(),
                          const SizedBox(height: 16),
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
        const SizedBox(width: 16),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                DummyData.punchInSuccessTitle,
                style: TextStyle(
                  color: AppColors.textDark,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 4),
              Text(
                DummyData.punchInSuccessSubtitle,
                style: TextStyle(
                  color: AppColors.textGrey,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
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
        const SizedBox(width: 12),
        Expanded(
          child: _buildInfoBox(
            label: 'Directions',
            title: DummyData.directionsTitle,
            subtitle: DummyData.directionsSubtitle,
          ),
        ),
        const SizedBox(width: 12),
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
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFF1F5F9)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: AppColors.textGrey,
              fontSize: 11,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            title,
            style: const TextStyle(
              color: AppColors.textDark,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 2),
          Text(
            subtitle,
            style: const TextStyle(
              color: AppColors.textGrey,
              fontSize: 12,
            ),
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
            bottom: index < logs.length - 1 ? 14 : 0,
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
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  logs[index],
                  style: const TextStyle(
                    color: AppColors.textDark,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              const Text(
                DummyData.punchInSuccessTime,
                style: TextStyle(
                  color: AppColors.textGrey,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  /// Bottom action bar with countdown text & action buttons
  Widget _buildBottomActionBar(BuildContext context) {
    return Row(
      children: [
        const Text(
          DummyData.backToHomeCountdownText,
          style: TextStyle(
            color: AppColors.textGrey,
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),

        const Spacer(),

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
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          ),
          child: const Text(
            DummyData.doneButtonText,
            style: TextStyle(
              color: AppColors.textDark,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        const SizedBox(width: 12),

        // Punch in next visitor Button
        ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            elevation: 0,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          child: const Text(
            DummyData.punchInNextVisitorButtonText,
            style: TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }

  /// Right Card 1: Card Issued
  Widget _buildCardIssuedCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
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
          const SizedBox(height: 14),

          // Physical / Digital Access Card Box
          Container(
            height: 170,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(14),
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
          const SizedBox(height: 14),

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
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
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
          const SizedBox(height: 4),
          const Text(
            DummyData.visitorBadgeSubtitle,
            style: TextStyle(
              color: AppColors.textGrey,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                backgroundColor: Colors.white,
                side: const BorderSide(color: AppColors.border, width: 1.5),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
              child: const Text(
                DummyData.printAgainButtonText,
                style: TextStyle(
                  color: AppColors.textDark,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
