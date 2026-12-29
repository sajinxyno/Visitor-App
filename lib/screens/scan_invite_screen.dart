import 'package:flutter/material.dart';
import '../data/dummy_data.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_radius.dart';
import '../theme/app_text_styles.dart';
import '../widgets/screen_header.dart';

class ScanInviteScreen extends StatefulWidget {
  const ScanInviteScreen({super.key});

  @override
  State<ScanInviteScreen> createState() => _ScanInviteScreenState();
}

class _ScanInviteScreenState extends State<ScanInviteScreen> {
  late final TextEditingController _inviteCodeController;

  @override
  void initState() {
    super.initState();
    _inviteCodeController = TextEditingController(text: DummyData.sampleInviteCode);
  }

  @override
  void dispose() {
    _inviteCodeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          // Header Bar
          ScreenHeader(
            title: DummyData.scanInviteHeaderTitle,
            subtitle: DummyData.deskLocation,
            time: DummyData.scanInviteTime,
            onBackPressed: () {
              if (Navigator.canPop(context)) {
                Navigator.pop(context);
              }
            },
          ),

          // Main Content
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final isSmall = constraints.maxWidth < 950;
                final leftWidth = isSmall ? 300.0 : 380.0;
                final gap = isSmall ? AppSpacing.medium : AppSpacing.large;

                return Padding(
                  padding: EdgeInsets.all(isSmall ? AppSpacing.medium : AppSpacing.large),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Left Column: Scanner Box & Manual Entry
                      SizedBox(
                        width: leftWidth,
                        child: Column(
                          children: [
                            // Camera Scanner Box
                            Expanded(
                              child: _buildCameraScannerCard(),
                            ),
                            const SizedBox(height: AppSpacing.regular),

                            // Manual Entry Box
                            _buildManualEntryCard(),
                          ],
                        ),
                      ),

                      SizedBox(width: gap),

                      // Right Column: Found Invitation & Before Entry Checklist
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            color: AppColors.surface,
                            borderRadius: AppRadius.largeRadius,
                            border: Border.all(color: AppColors.border),
                          ),
                          padding: EdgeInsets.all(isSmall ? AppSpacing.large : AppSpacing.extraLarge),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                          // Top Banner & Visitor Profile Header
                          _buildInvitationHeader(),

                          const SizedBox(height: AppSpacing.regular),

                          // 3 Summary Cards Row (Invited by, Purpose, Scheduled)
                          _buildSummaryInfoRow(),

                          const SizedBox(height: AppSpacing.large),

                          // Before Entry Checklist Steps
                          Expanded(
                            child: SingleChildScrollView(
                              child: _buildBeforeEntryChecklist(),
                            ),
                          ),

                          const SizedBox(height: AppSpacing.regular),

                          // Bottom Action Buttons
                          _buildBottomActionButtons(context),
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

  // ---------------------------------------------------------------------------
  // LEFT COLUMN WIDGETS
  // ---------------------------------------------------------------------------

  /// Dark camera scanner view with viewfinder brackets & laser line
  Widget _buildCameraScannerCard() {
    const softGrey = Color(0xFF64748B);
    const tealColor = Color(0xFF2DD4BF);

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.darkNavy,
        borderRadius: AppRadius.largeRadius,
      ),
      padding: const EdgeInsets.all(AppSpacing.extraLarge),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Spacer(),

          // QR Corner Brackets Frame with Graphic
          SizedBox(
            width: 210,
            height: 210,
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Top-Left Corner Bracket (Thicker ~3.5px with rounded corner)
                Positioned(
                  top: 0,
                  left: 0,
                  child: Container(
                    width: 36,
                    height: 36,
                    decoration: const BoxDecoration(
                      border: Border(
                        top: BorderSide(color: tealColor, width: 3.5),
                        left: BorderSide(color: tealColor, width: 3.5),
                      ),
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(8),
                      ),
                    ),
                  ),
                ),
                // Top-Right Corner Bracket
                Positioned(
                  top: 0,
                  right: 0,
                  child: Container(
                    width: 36,
                    height: 36,
                    decoration: const BoxDecoration(
                      border: Border(
                        top: BorderSide(color: tealColor, width: 3.5),
                        right: BorderSide(color: tealColor, width: 3.5),
                      ),
                      borderRadius: BorderRadius.only(
                        topRight: Radius.circular(8),
                      ),
                    ),
                  ),
                ),
                // Bottom-Left Corner Bracket
                Positioned(
                  bottom: 0,
                  left: 0,
                  child: Container(
                    width: 36,
                    height: 36,
                    decoration: const BoxDecoration(
                      border: Border(
                        bottom: BorderSide(color: tealColor, width: 3.5),
                        left: BorderSide(color: tealColor, width: 3.5),
                      ),
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(8),
                      ),
                    ),
                  ),
                ),
                // Bottom-Right Corner Bracket
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    width: 36,
                    height: 36,
                    decoration: const BoxDecoration(
                      border: Border(
                        bottom: BorderSide(color: tealColor, width: 3.5),
                        right: BorderSide(color: tealColor, width: 3.5),
                      ),
                      borderRadius: BorderRadius.only(
                        bottomRight: Radius.circular(8),
                      ),
                    ),
                  ),
                ),

                // Center QR Graphic Grid (2x2 grid, 30% larger)
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Row 1: Two top finder squares
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _buildQrFinderSquare(color: softGrey),
                        const SizedBox(width: AppSpacing.medium),
                        _buildQrFinderSquare(color: softGrey),
                      ],
                    ),

                    // Gap between rows with laser scan line extending past icon
                    SizedBox(
                      height: AppSpacing.mediumLarge,
                      width: 140, // Extends past the 80px QR icon on both sides
                      child: Center(
                        child: Container(
                          height: 2.5,
                          decoration: BoxDecoration(
                            color: tealColor,
                            boxShadow: [
                              BoxShadow(
                                color: tealColor.withValues(alpha: 0.6),
                                blurRadius: 4,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    // Row 2: Bottom-left finder square + Bottom-right small square aligned to TOP
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _buildQrFinderSquare(color: softGrey),
                        const SizedBox(width: AppSpacing.medium),
                        SizedBox(
                          width: 34,
                          height: 34,
                          child: Align(
                            alignment: Alignment.topCenter,
                            child: Container(
                              width: 14,
                              height: 14,
                              decoration: BoxDecoration(
                                color: softGrey,
                                borderRadius: BorderRadius.circular(2),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),

          const Spacer(),

          // Camera Instructions
          const Text(
            DummyData.holdQrInstructionsTitle,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          const Text(
            DummyData.holdQrInstructionsSubtitle,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Color(0xFF94A3B8),
              fontSize: 12,
            ),
          ),
          const SizedBox(height: AppSpacing.medium),
        ],
      ),
    );
  }

  Widget _buildQrFinderSquare({required Color color}) {
    return Container(
      width: 34,
      height: 34,
      decoration: BoxDecoration(
        border: Border.all(color: color, width: 3.5),
        borderRadius: BorderRadius.circular(4),
      ),
      padding: const EdgeInsets.all(5),
      child: Container(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(1.5),
        ),
      ),
    );
  }

  /// Manual Invite Code Entry Box
  Widget _buildManualEntryCard() {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.regular),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppRadius.largeRadius,
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            DummyData.noQrEnterCodeTitle,
            style: TextStyle(
              color: AppColors.textDark,
              fontSize: 13,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: AppSpacing.semiMedium),
          Row(
            children: [
              Expanded(
                child: Container(
                  height: 46,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: AppRadius.mediumRadius,
                    border: Border.all(color: AppColors.border),
                  ),
                  child: TextField(
                    controller: _inviteCodeController,
                    style: const TextStyle(
                      color: AppColors.textDark,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.0,
                    ),
                    decoration: const InputDecoration(
                      contentPadding:
                          EdgeInsets.symmetric(horizontal: AppSpacing.mediumLarge, vertical: AppSpacing.medium),
                      border: InputBorder.none,
                      isDense: true,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.semiMedium),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.navy,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 22,
                    vertical: AppSpacing.mediumLarge,
                  ),
                  shape: const RoundedRectangleBorder(
                    borderRadius: AppRadius.mediumRadius,
                  ),
                ),
                child: const Text(
                  'Find',
                  style: AppTextStyles.primaryButton,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // RIGHT COLUMN WIDGETS
  // ---------------------------------------------------------------------------

  /// Invitation Status Banner & Visitor Profile Header
  Widget _buildInvitationHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Status Pill Banner
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.regular,
            vertical: AppSpacing.medium,
          ),
          decoration: BoxDecoration(
            color: AppColors.primaryLight,
            borderRadius: AppRadius.regularRadius,
          ),
          child: const Row(
            children: [
              Icon(
                Icons.check,
                color: AppColors.primary,
                size: 18,
              ),
              SizedBox(width: AppSpacing.semiMedium),
              Expanded(
                child: Text(
                  DummyData.invitationFoundBanner,
                  style: AppTextStyles.link,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: AppSpacing.regular),

        // Visitor Avatar & Info
        Row(
          children: [
            CircleAvatar(
              radius: AppSpacing.extraLarge,
              backgroundColor: AppColors.primaryLight,
              child: Text(
                DummyData.inviteVisitorInitials,
                style: const TextStyle(
                  color: AppColors.primary,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.mediumLarge),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  DummyData.inviteVisitorName,
                  style: AppTextStyles.screenTitle,
                ),
                SizedBox(height: 2),
                Text(
                  DummyData.inviteVisitorSubtitle,
                  style: AppTextStyles.subtitle,
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  /// 3 Summary Cards Row (Invited by, Purpose, Scheduled)
  Widget _buildSummaryInfoRow() {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.regular),
      decoration: BoxDecoration(
        color: AppColors.surfaceSubtle,
        borderRadius: AppRadius.regularRadius,
        border: Border.all(color: AppColors.neutralLight),
      ),
      child: Row(
        children: [
          Expanded(
            child: _buildSummaryBox(
              label: 'Invited by',
              title: DummyData.invitedByHost,
              subtitle: DummyData.invitedByCompany,
            ),
          ),
          Container(height: 36, width: 1, color: AppColors.border),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(left: AppSpacing.regular),
              child: _buildSummaryBox(
                label: 'Purpose',
                title: DummyData.invitePurpose,
                subtitle: DummyData.inviteDuration,
              ),
            ),
          ),
          Container(height: 36, width: 1, color: AppColors.border),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(left: AppSpacing.regular),
              child: _buildSummaryBox(
                label: 'Scheduled',
                title: DummyData.inviteScheduledTime,
                subtitle: DummyData.inviteArrivalStatus,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryBox({
    required String label,
    required String title,
    required String subtitle,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextStyles.smallCaption,
        ),
        const SizedBox(height: AppSpacing.xs),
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
    );
  }

  /// "Before entry" Checklist Steps
  Widget _buildBeforeEntryChecklist() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Before entry',
          style: AppTextStyles.cardTitle,
        ),
        const SizedBox(height: AppSpacing.medium),

        // Step 1: Confirm identity (Active step with button)
        Container(
          padding: const EdgeInsets.all(AppSpacing.regular),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: AppRadius.regularRadius,
            border: Border.all(color: AppColors.border),
          ),
          child: Row(
            children: [
              Container(
                width: 26,
                height: 26,
                decoration: const BoxDecoration(
                  color: AppColors.warningAmberLight,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: const Text(
                  '1',
                  style: TextStyle(
                    color: AppColors.warningAmber,
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.mediumLarge),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Confirm identity',
                      style: AppTextStyles.cardTitle,
                    ),
                    SizedBox(height: 2),
                    Text(
                      "Scan the visitor's QID so it matches the invitation",
                      style: AppTextStyles.caption,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.medium),
              OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  backgroundColor: Colors.white,
                  side: const BorderSide(color: AppColors.primary, width: 1.5),
                  shape: const RoundedRectangleBorder(
                    borderRadius: AppRadius.smallRadius,
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.regular,
                    vertical: AppSpacing.semiMedium,
                  ),
                ),
                child: const Text(
                  'Scan QID',
                  style: AppTextStyles.link,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: AppSpacing.medium),

        // Step 2: Host already approved (Completed step)
        Container(
          padding: const EdgeInsets.all(AppSpacing.regular),
          decoration: BoxDecoration(
            color: AppColors.surfaceSubtle,
            borderRadius: AppRadius.regularRadius,
            border: Border.all(color: AppColors.neutralLight),
          ),
          child: Row(
            children: [
              Container(
                width: 26,
                height: 26,
                decoration: const BoxDecoration(
                  color: AppColors.primaryLight,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: const Icon(
                  Icons.check,
                  color: AppColors.primary,
                  size: 16,
                ),
              ),
              const SizedBox(width: AppSpacing.mediumLarge),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Host already approved',
                      style: AppTextStyles.cardTitle,
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Pre-registered visits skip the approval step; host gets an arrival alert',
                      style: AppTextStyles.caption,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: AppSpacing.medium),

        // Step 3: Issue access card (Pending step)
        Container(
          padding: const EdgeInsets.all(AppSpacing.regular),
          decoration: BoxDecoration(
            color: AppColors.surfaceSubtle,
            borderRadius: AppRadius.regularRadius,
            border: Border.all(color: AppColors.neutralLight),
          ),
          child: Row(
            children: [
              Container(
                width: 26,
                height: 26,
                decoration: const BoxDecoration(
                  color: AppColors.neutralLight,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: const Text(
                  '3',
                  style: TextStyle(
                    color: AppColors.textGrey,
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.mediumLarge),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Issue access card',
                      style: AppTextStyles.cardTitle,
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Tap a card on the reader · next free card V-0158',
                      style: AppTextStyles.caption,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// Bottom Action Buttons Row (Cancel & Confirm Punch In)
  Widget _buildBottomActionButtons(BuildContext context) {
    return Row(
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
            side: const BorderSide(color: AppColors.border, width: 1.5),
            shape: const RoundedRectangleBorder(
              borderRadius: AppRadius.mediumRadius,
            ),
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.extraLarge,
              vertical: AppSpacing.mediumLarge,
            ),
          ),
          child: const Text(
            'Cancel',
            style: AppTextStyles.secondaryButton,
          ),
        ),
        const SizedBox(width: AppSpacing.medium),
        ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            elevation: 0,
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.large,
              vertical: AppSpacing.mediumLarge,
            ),
            shape: const RoundedRectangleBorder(
              borderRadius: AppRadius.mediumRadius,
            ),
          ),
          child: const Text(
            'Confirm Punch In',
            style: AppTextStyles.primaryButton,
          ),
        ),
      ],
    );
  }
}
