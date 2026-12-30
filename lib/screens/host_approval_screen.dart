import 'package:flutter/material.dart';
import '../data/dummy_data.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_radius.dart';
import '../theme/app_text_styles.dart';
import '../widgets/screen_header.dart';

class HostApprovalScreen extends StatefulWidget {
  const HostApprovalScreen({super.key});

  @override
  State<HostApprovalScreen> createState() => _HostApprovalScreenState();
}

class _HostApprovalScreenState extends State<HostApprovalScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          // Header Bar
          ScreenHeader(
            title: DummyData.hostApprovalHeaderTitle,
            subtitle: DummyData.deskLocation,
            time: DummyData.hostApprovalTime,
            onBackPressed: () {
              if (Navigator.canPop(context)) {
                Navigator.pop(context);
              }
            },
          ),

          // Main Layout Area
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final isSmall = constraints.maxWidth < 950;
                final leftWidth = isSmall ? 280.0 : 350.0;
                final gap = isSmall ? AppSpacing.medium : AppSpacing.large;

                return Padding(
                  padding: EdgeInsets.all(isSmall ? AppSpacing.medium : AppSpacing.large),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Left Card: Visitor Info Summary
                      SizedBox(
                        width: leftWidth,
                        child: Container(
                          decoration: BoxDecoration(
                            color: AppColors.surface,
                            borderRadius: AppRadius.largeRadius,
                            border: Border.all(color: AppColors.border),
                          ),
                          padding: EdgeInsets.all(isSmall ? AppSpacing.medium : AppSpacing.large),
                          child: SingleChildScrollView(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                          const Text(
                            DummyData.walkInVisitorTag,
                            style: TextStyle(
                              color: AppColors.textGrey,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.mediumLarge),

                          // Profile Box
                          _buildVisitorProfileRow(),

                          const SizedBox(height: AppSpacing.extraLarge),

                          // Visit Details Key-Value List (Laid out neatly without overlap)
                          _buildVisitDetailRow('Visiting', DummyData.sampleOffice),
                          const SizedBox(height: AppSpacing.medium),
                          _buildVisitDetailRow('Host', DummyData.sampleHost),
                          const SizedBox(height: AppSpacing.medium),
                          _buildVisitDetailRow('Purpose', DummyData.samplePurpose),
                          const SizedBox(height: AppSpacing.medium),
                          _buildVisitDetailRow('Duration', '1 hour'),

                          const SizedBox(height: 24),

                          // Notice Banner
                          Container(
                            padding: const EdgeInsets.all(AppSpacing.mediumLarge),
                            decoration: BoxDecoration(
                              color: AppColors.surfaceSubtle,
                              borderRadius: AppRadius.regularRadius,
                              border: Border.all(color: AppColors.neutralLight),
                            ),
                            child: Text(
                              DummyData.seatNoticeText,
                              style: const TextStyle(
                                color: AppColors.textDark,
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                height: 1.35,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                      ),

                  SizedBox(width: gap),

                  // Right Card: Waiting status & Host actions
                  Expanded(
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
                          // Waiting Header Banner
                          _buildWaitingHeader(),

                          const SizedBox(height: AppSpacing.large),

                          // Main Status & Actions Scrollable Area
                          Expanded(
                            child: SingleChildScrollView(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Notification Channels Status Card
                                  _buildNotificationStatusCard(),

                                  const SizedBox(height: AppSpacing.large),

                                  // Call Office & Record Response Box
                                  _buildCallOfficeCard(),
                                ],
                              ),
                            ),
                          ),

                          const SizedBox(height: AppSpacing.regular),

                          // Bottom Action: Cancel Visit Button
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              OutlinedButton(
                                onPressed: () {
                                  if (Navigator.canPop(context)) {
                                    Navigator.pop(context);
                                  }
                                },
                                style: OutlinedButton.styleFrom(
                                  backgroundColor: Colors.white,
                                  side: const BorderSide(
                                    color: AppColors.border,
                                    width: 1.5,
                                  ),
                                  shape: const RoundedRectangleBorder(
                                    borderRadius: AppRadius.mediumRadius,
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: AppSpacing.extraLarge,
                                    vertical: AppSpacing.mediumLarge,
                                  ),
                                ),
                                child: const Text(
                                  DummyData.cancelVisitButtonText,
                                  style: AppTextStyles.secondaryButton,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
        ],
      ),
    );
  }

  /// Left Card: Visitor Profile Row
  Widget _buildVisitorProfileRow() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 85,
          height: 95,
          decoration: BoxDecoration(
            color: AppColors.neutralLight,
            borderRadius: AppRadius.regularRadius,
          ),
          alignment: Alignment.center,
          child: const Text(
            'Live photo',
            style: AppTextStyles.smallCaption,
          ),
        ),
        const SizedBox(width: AppSpacing.mediumLarge),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                DummyData.sampleFullNameEn,
                style: AppTextStyles.headerTitle,
              ),
              SizedBox(height: AppSpacing.xs),
              Text(
                DummyData.sampleCompany,
                style: AppTextStyles.subtitle,
              ),
              SizedBox(height: AppSpacing.xs),
              Text(
                DummyData.sampleMobile,
                style: AppTextStyles.subtitle,
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// Left Card: Key-Value Visit Detail Row
  Widget _buildVisitDetailRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 80,
          child: Text(
            label,
            style: AppTextStyles.subtitle,
          ),
        ),
        Expanded(
          child: Text(
            value,
            textAlign: TextAlign.right,
            style: const TextStyle(
              color: AppColors.textDark,
              fontSize: 13,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }

  /// Right Card: Waiting for Host Header
  Widget _buildWaitingHeader() {
    return Row(
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: const BoxDecoration(
            color: AppColors.warningAmberLight,
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.access_time_filled,
            color: AppColors.warningAmber,
            size: 24,
          ),
        ),
        const SizedBox(width: AppSpacing.mediumLarge),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                DummyData.waitingForHostTitle,
                style: AppTextStyles.screenTitle,
              ),
              SizedBox(height: 3),
              Text(
                DummyData.waitingForHostSubtitle,
                style: AppTextStyles.subtitle,
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// Right Card: Delivery Status Checklist Card
  Widget _buildNotificationStatusCard() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: AppRadius.semiLargeRadius,
        border: Border.all(color: AppColors.border),
      ),
      child: const Column(
        children: [
          _NotificationChannelRow(
            icon: Icons.check,
            iconColor: AppColors.primary,
            text: DummyData.pushNotificationStatus,
            isBold: true,
          ),
          SizedBox(height: AppSpacing.mediumLarge),
          _NotificationChannelRow(
            icon: Icons.check,
            iconColor: AppColors.primary,
            text: DummyData.smsNotificationStatus,
            isBold: true,
          ),
          SizedBox(height: AppSpacing.mediumLarge),
          _NotificationChannelRow(
            icon: Icons.circle_outlined,
            iconColor: AppColors.textGrey,
            text: DummyData.delegateNotificationStatus,
            isBold: false,
          ),
        ],
      ),
    );
  }

  /// Right Card: Call Office & Record Response Box
  Widget _buildCallOfficeCard() {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.large),
      decoration: BoxDecoration(
        color: AppColors.surfaceSubtle,
        borderRadius: AppRadius.semiLargeRadius,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            DummyData.callOfficeHeader,
            style: AppTextStyles.cardTitle,
          ),
          const SizedBox(height: AppSpacing.medium),

          // Call Buttons Row
          Wrap(
            spacing: AppSpacing.medium,
            runSpacing: AppSpacing.semiMedium,
            children: [
              OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  backgroundColor: Colors.white,
                  side: const BorderSide(color: AppColors.border, width: 1.5),
                  shape: const RoundedRectangleBorder(
                    borderRadius: AppRadius.mediumRadius,
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: AppSpacing.medium,
                  ),
                ),
                child: const Text(
                  DummyData.callHostExtText,
                  style: TextStyle(
                    color: AppColors.textDark,
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  backgroundColor: Colors.white,
                  side: const BorderSide(color: AppColors.border, width: 1.5),
                  shape: const RoundedRectangleBorder(
                    borderRadius: AppRadius.mediumRadius,
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: AppSpacing.medium,
                  ),
                ),
                child: const Text(
                  DummyData.callReceptionExtText,
                  style: TextStyle(
                    color: AppColors.textDark,
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: AppSpacing.regular),

          const Text(
            DummyData.recordHostResponseInstruction,
            style: AppTextStyles.caption,
          ),

          const SizedBox(height: AppSpacing.semiMedium),

          // Decision Buttons Row
          Row(
            children: [
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.extraLarge,
                    vertical: AppSpacing.medium,
                  ),
                  shape: const RoundedRectangleBorder(
                    borderRadius: AppRadius.mediumRadius,
                  ),
                ),
                child: const Text(
                  DummyData.hostSaidYesButtonText,
                  style: AppTextStyles.primaryButton,
                ),
              ),
              const SizedBox(width: AppSpacing.medium),
              OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  backgroundColor: Colors.white,
                  side: const BorderSide(
                    color: AppColors.dangerBorder,
                    width: 1.5,
                  ),
                  shape: const RoundedRectangleBorder(
                    borderRadius: AppRadius.mediumRadius,
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.extraLarge,
                    vertical: AppSpacing.medium,
                  ),
                ),
                child: const Text(
                  DummyData.hostSaidNoButtonText,
                  style: TextStyle(
                    color: AppColors.danger,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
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

class _NotificationChannelRow extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String text;
  final bool isBold;

  const _NotificationChannelRow({
    required this.icon,
    required this.iconColor,
    required this.text,
    required this.isBold,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          icon,
          color: iconColor,
          size: 18,
        ),
        const SizedBox(width: AppSpacing.medium),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              color: isBold ? AppColors.textDark : AppColors.textGrey,
              fontSize: 13,
              fontWeight: isBold ? FontWeight.w600 : FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}
