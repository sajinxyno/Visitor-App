import 'package:flutter/material.dart';
import '../data/dummy_data.dart';
import '../models/visitor_visit.dart';
import '../services/home_service.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_radius.dart';
import '../theme/app_text_styles.dart';
import '../widgets/screen_header.dart';

class PunchOutScreen extends StatefulWidget {
  final VisitorVisit? visitor;

  const PunchOutScreen({
    super.key,
    this.visitor,
  });

  @override
  State<PunchOutScreen> createState() => _PunchOutScreenState();
}

class _PunchOutScreenState extends State<PunchOutScreen> {
  final HomeService _homeService = HomeService();
  late final TextEditingController _searchController;
  late final TextEditingController _commentController;
  bool _isCardReturned = true;
  bool _isIdReturned = true;
  int _selectedRating = 4; // 4 stars selected out of 5
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    _commentController = TextEditingController(text: 'Visit completed.');
  }

  @override
  void dispose() {
    _searchController.dispose();
    _commentController.dispose();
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
            title: DummyData.punchOutHeaderTitle,
            subtitle: DummyData.deskLocation,
            time: DummyData.punchOutHeaderTime,
            onBackPressed: () {
              if (Navigator.canPop(context)) {
                Navigator.pop(context);
              }
            },
          ),

          // Main Content Layout Area
          Expanded(
            child: Padding(
              padding: AppSpacing.paddingScreen,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Left Column: Reader Card & Quick Scan / Search
                  SizedBox(
                    width: 360,
                    child: Column(
                      children: [
                        // Tap Access Card Reader Panel
                       Expanded(child: _buildCardReaderPanel()),

                        const SizedBox(height: AppSpacing.mediumLarge),

                        // Scan QID & Scan Badge Buttons
                        _buildQuickScanButtons(),

                        const SizedBox(height: AppSpacing.mediumLarge),

                        // Search Input Box
                        _buildSearchInputBox(),
                      ],
                    ),
                  ),

                  const SizedBox(width: AppSpacing.large),

                  // Right Column: Detected Visitor Details & Punch Out Options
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
                          Expanded(
                            child: SingleChildScrollView(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Detected Visitor Profile Header
                                  _buildDetectedVisitorHeader(),

                                  const SizedBox(height: AppSpacing.large),

                                  // Summary Columns (Met with, Punch in, Punch out)
                                  _buildVisitSummaryRow(),

                                  const SizedBox(height: AppSpacing.large),

                                  // Total Time on Premises & Overstay Banner
                                  _buildTimeOnPremisesRow(),

                                  const SizedBox(height: AppSpacing.large),

                                  // Access Card Return Options
                                  _buildCardReturnSection(),

                                  const SizedBox(height: AppSpacing.large),

                                  // ID Return Options
                                  _buildIdReturnSection(),

                                  const SizedBox(height: AppSpacing.large),

                                  // Visitor Rating (Optional)
                                  _buildVisitorRatingRow(),

                                  const SizedBox(height: AppSpacing.large),

                                  // Exit Comment Field
                                  _buildExitCommentSection(),
                                ],
                              ),
                            ),
                          ),

                          const SizedBox(height: AppSpacing.regular),
                          const Divider(color: AppColors.border, height: 1),
                          const SizedBox(height: AppSpacing.regular),

                          // Bottom Action Buttons (Cancel & Confirm Punch Out)
                          _buildBottomActionButtons(context),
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

  // ---------------------------------------------------------------------------
  // LEFT COLUMN WIDGETS
  // ---------------------------------------------------------------------------

  /// Dark Navy Tap Access Card Panel with concentric circles
  Widget _buildCardReaderPanel() {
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

          // Concentric Circles Graphic with Contactless Icon
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withValues(alpha: 0.08),
            ),
            alignment: Alignment.center,
            child: Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.12),
              ),
              alignment: Alignment.center,
              child: const Icon(
                Icons.cast,
                color: Colors.white,
                size: 36,
              ),
            ),
          ),

          const SizedBox(height: AppSpacing.extraLarge),

          // Instructions
          const Text(
            DummyData.tapAccessCardTitle,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: AppSpacing.small),
          const Text(
            DummyData.tapAccessCardSubtitle,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white70,
              fontSize: 13,
              height: 1.4,
            ),
          ),

          const Spacer(),
        ],
      ),
    );
  }

  /// Scan QID & Scan Badge QR Buttons Row
  Widget _buildQuickScanButtons() {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton.icon(
            onPressed: () {},
            icon: const Icon(
              Icons.badge_outlined,
              color: AppColors.primary,
              size: 18,
            ),
            label: const Text(
              'Scan QID',
              style: AppTextStyles.secondaryButton,
            ),
            style: OutlinedButton.styleFrom(
              backgroundColor: Colors.white,
              side: const BorderSide(color: AppColors.border, width: 1.5),
              shape: const RoundedRectangleBorder(
                borderRadius: AppRadius.mediumRadius,
              ),
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.medium),
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.medium),
        Expanded(
          child: OutlinedButton.icon(
            onPressed: () {},
            icon: const Icon(
              Icons.qr_code_scanner,
              color: AppColors.primary,
              size: 18,
            ),
            label: const Text(
              'Scan badge QR',
              style: AppTextStyles.secondaryButton,
            ),
            style: OutlinedButton.styleFrom(
              backgroundColor: Colors.white,
              side: const BorderSide(color: AppColors.border, width: 1.5),
              shape: const RoundedRectangleBorder(
                borderRadius: AppRadius.mediumRadius,
              ),
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.medium),
            ),
          ),
        ),
      ],
    );
  }

  /// Search Input Box
  Widget _buildSearchInputBox() {
    return Container(
      height: 46,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: AppRadius.mediumRadius,
        border: Border.all(color: AppColors.border),
      ),
      child: TextField(
        controller: _searchController,
        style: AppTextStyles.body,
        decoration: const InputDecoration(
          hintText: 'Or search name, mobile, card no.',
          hintStyle: TextStyle(
            color: AppColors.textGrey,
            fontSize: 13,
          ),
          prefixIcon: Icon(
            Icons.search,
            color: AppColors.textGrey,
            size: 20,
          ),
          contentPadding: EdgeInsets.symmetric(vertical: AppSpacing.medium),
          border: InputBorder.none,
          isDense: true,
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // RIGHT COLUMN WIDGETS
  // ---------------------------------------------------------------------------

  /// Visitor Avatar, Name & Card Detected Pill Tag
  Widget _buildDetectedVisitorHeader() {
    final v = widget.visitor;
    final name = v?.visitorName.isNotEmpty == true ? v!.visitorName : DummyData.sampleFullNameEn;
    final company = v?.visitorCompany.isNotEmpty == true ? v!.visitorCompany : 'Qatar Logistics';
    final cardNo = v?.cardNumber.isNotEmpty == true ? v!.cardNumber : '284••••312';
    final purpose = v?.purpose.isNotEmpty == true ? v!.purpose : 'Business meeting';
    final initials = v?.visitorName.isNotEmpty == true
        ? v!.visitorName.split(' ').map((s) => s.isNotEmpty ? s[0] : '').take(2).join().toUpperCase()
        : 'AK';

    return Row(
      children: [
        CircleAvatar(
          radius: AppSpacing.extraLarge,
          backgroundColor: AppColors.primaryLight,
          child: Text(
            initials,
            style: const TextStyle(
              color: AppColors.primary,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.mediumLarge),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: AppTextStyles.screenTitle,
              ),
              const SizedBox(height: 3),
              Text(
                '$company · QID $cardNo · $purpose',
                style: AppTextStyles.subtitle,
              ),
            ],
          ),
        ),
        const SizedBox(width: AppSpacing.medium),

        // Detected Card Tag Pill
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.mediumLarge,
            vertical: AppSpacing.xxs,
          ),
          decoration: BoxDecoration(
            color: AppColors.primaryLight,
            borderRadius: AppRadius.extraLargeRadius,
          ),
          child: const Text(
            DummyData.detectedCardPillText,
            style: TextStyle(
              color: AppColors.primary,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }

  /// 3 Summary Boxes (Met with, Punch in, Punch out)
  Widget _buildVisitSummaryRow() {
    final v = widget.visitor;
    final hostName = v?.hostName.isNotEmpty == true ? v!.hostName : DummyData.sampleHostName;
    final tenantFloor = v != null && v.tenantName.isNotEmpty
        ? '${v.tenantName} · Floor ${v.floor}'
        : 'Al Noor Legal · Floor 12';
    final punchInTime = v?.punchInTime.isNotEmpty == true ? v!.punchInTime : DummyData.samplePunchedInTime;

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
            child: _buildSummaryColumn(
              label: 'Met with',
              title: hostName,
              subtitle: tenantFloor,
            ),
          ),
          Container(height: 36, width: 1, color: AppColors.border),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(left: AppSpacing.regular),
              child: _buildSummaryColumn(
                label: 'Punch in',
                title: punchInTime,
                subtitle: 'Desk 1 · Maria R.',
              ),
            ),
          ),
          Container(height: 36, width: 1, color: AppColors.border),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(left: AppSpacing.regular),
              child: _buildSummaryColumn(
                label: 'Punch out',
                title: DummyData.punchOutHeaderTime,
                subtitle: 'Now',
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryColumn({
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

  /// Total Time on Premises & Overstay Pill (Neatly laid out on 1 line)
  Widget _buildTimeOnPremisesRow() {
    final v = widget.visitor;
    final timeInside = v != null ? v.timeInside : DummyData.sampleTotalTimeOnPremises;
    final overstay = v?.overstay == true;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              DummyData.totalTimeOnPremisesLabel,
              style: AppTextStyles.subtitle,
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              timeInside,
              style: const TextStyle(
                color: AppColors.primary,
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const Spacer(),

        // Overstaying Tag Pill (if overstaying)
        if (overstay)
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.mediumLarge,
              vertical: 7,
            ),
            decoration: BoxDecoration(
              color: AppColors.warningLight,
              borderRadius: AppRadius.semiLargeRadius,
            ),
            child: const Text(
              DummyData.overstayNoticeText,
              style: TextStyle(
                color: AppColors.warning,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
      ],
    );
  }

  /// Access Card Return Buttons (Card returned vs Not returned / lost)
  Widget _buildCardReturnSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          DummyData.accessCardSectionTitle,
          style: TextStyle(
            color: AppColors.textDark,
            fontSize: 13,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: AppSpacing.semiMedium),
        Row(
          children: [
            // Card Returned Button (Selected)
            Expanded(
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    _isCardReturned = true;
                  });
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: AppSpacing.medium),
                  decoration: BoxDecoration(
                    color: _isCardReturned
                        ? AppColors.primaryLight
                        : Colors.white,
                    borderRadius: AppRadius.mediumRadius,
                    border: Border.all(
                      color: _isCardReturned
                          ? AppColors.primary
                          : AppColors.border,
                      width: 1.5,
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.check,
                        color: _isCardReturned
                            ? AppColors.primary
                            : AppColors.textDark,
                        size: 18,
                      ),
                      const SizedBox(width: AppSpacing.small),
                      Text(
                        DummyData.cardReturnedButtonText,
                        style: TextStyle(
                          color: _isCardReturned
                              ? AppColors.primary
                              : AppColors.textDark,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.medium),

            // Not Returned / Lost Button
            Expanded(
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    _isCardReturned = false;
                  });
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: AppSpacing.medium),
                  decoration: BoxDecoration(
                    color: !_isCardReturned
                        ? AppColors.dangerLight
                        : Colors.white,
                    borderRadius: AppRadius.mediumRadius,
                    border: Border.all(
                      color: !_isCardReturned
                          ? AppColors.danger
                          : AppColors.border,
                      width: 1.5,
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.error_outline,
                        color: !_isCardReturned
                            ? AppColors.danger
                            : AppColors.textDark,
                        size: 18,
                      ),
                      const SizedBox(width: AppSpacing.small),
                      Text(
                        DummyData.cardNotReturnedButtonText,
                        style: TextStyle(
                          color: !_isCardReturned
                              ? AppColors.danger
                              : AppColors.textDark,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  /// ID Return Buttons (ID returned vs Not returned)
  Widget _buildIdReturnSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Visitor ID Returned',
          style: TextStyle(
            color: AppColors.textDark,
            fontSize: 13,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: AppSpacing.semiMedium),
        Row(
          children: [
            // ID Returned Button (Selected)
            Expanded(
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    _isIdReturned = true;
                  });
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: AppSpacing.medium),
                  decoration: BoxDecoration(
                    color: _isIdReturned
                        ? AppColors.primaryLight
                        : Colors.white,
                    borderRadius: AppRadius.mediumRadius,
                    border: Border.all(
                      color: _isIdReturned
                          ? AppColors.primary
                          : AppColors.border,
                      width: 1.5,
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.check,
                        color: _isIdReturned
                            ? AppColors.primary
                            : AppColors.textDark,
                        size: 18,
                      ),
                      const SizedBox(width: AppSpacing.small),
                      Text(
                        'ID Returned',
                        style: TextStyle(
                          color: _isIdReturned
                              ? AppColors.primary
                              : AppColors.textDark,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.medium),

            // ID Not Returned Button
            Expanded(
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    _isIdReturned = false;
                  });
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: AppSpacing.medium),
                  decoration: BoxDecoration(
                    color: !_isIdReturned
                        ? AppColors.dangerLight
                        : Colors.white,
                    borderRadius: AppRadius.mediumRadius,
                    border: Border.all(
                      color: !_isIdReturned
                          ? AppColors.danger
                          : AppColors.border,
                      width: 1.5,
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.error_outline,
                        color: !_isIdReturned
                            ? AppColors.danger
                            : AppColors.textDark,
                        size: 18,
                      ),
                      const SizedBox(width: AppSpacing.small),
                      Text(
                        'ID Not Returned',
                        style: TextStyle(
                          color: !_isIdReturned
                              ? AppColors.danger
                              : AppColors.textDark,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  /// Exit Comment Text Field Section
  Widget _buildExitCommentSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Exit Comment',
          style: TextStyle(
            color: AppColors.textDark,
            fontSize: 13,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: AppSpacing.semiMedium),
        TextField(
          controller: _commentController,
          maxLines: 2,
          style: AppTextStyles.body,
          decoration: InputDecoration(
            hintText: 'Enter exit comment or notes...',
            hintStyle: const TextStyle(
              color: AppColors.textGrey,
              fontSize: 13,
            ),
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.all(AppSpacing.medium),
            border: OutlineInputBorder(
              borderRadius: AppRadius.mediumRadius,
              borderSide: const BorderSide(color: AppColors.border),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: AppRadius.mediumRadius,
              borderSide: const BorderSide(color: AppColors.border),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: AppRadius.mediumRadius,
              borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
            ),
          ),
        ),
      ],
    );
  }

  /// Visitor Rating (Optional) Row with 5 Star Buttons
  Widget _buildVisitorRatingRow() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          DummyData.visitorRatingLabel,
          style: TextStyle(
            color: AppColors.textDark,
            fontSize: 13,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: AppSpacing.semiMedium),

        // 5 Interactive Star Rating Boxes
        Row(
          children: List.generate(5, (index) {
            final starNumber = index + 1;
            final isFilled = starNumber <= _selectedRating;

            return GestureDetector(
              onTap: () {
                setState(() {
                  _selectedRating = starNumber;
                });
              },
              child: Container(
                width: 36,
                height: 36,
                margin: const EdgeInsets.only(right: AppSpacing.small),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: AppRadius.smallRadius,
                  border: Border.all(color: AppColors.border),
                ),
                alignment: Alignment.center,
                child: Icon(
                  isFilled ? Icons.star : Icons.star_border,
                  color: isFilled ? AppColors.warningAmber : AppColors.border,
                  size: 20,
                ),
              ),
            );
          }),
        ),
      ],
    );
  }

  /// Bottom Action Buttons Row (Cancel & Confirm Punch Out)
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

        // Confirm Punch Out
        ElevatedButton.icon(
          onPressed: _isLoading
              ? null
              : () async {
                  setState(() {
                    _isLoading = true;
                  });

                  final messenger = ScaffoldMessenger.of(context);
                  final nav = Navigator.of(context);

                  try {
                    final visitId = widget.visitor?.id ?? 1;
                    final body = {
                      "card_returned": _isCardReturned,
                      "id_returned": _isIdReturned,
                      "exit_rating": _selectedRating,
                      "exit_comment": _commentController.text.trim(),
                    };

                    await _homeService.checkOutVisitor(
                      visitId: visitId,
                      body: body,
                    );

                    if (!mounted) return;

                    messenger.showSnackBar(
                      const SnackBar(
                        content: Text('Visitor checked out successfully'),
                      ),
                    );

                    nav.pop(true);
                  } catch (e) {
                    if (!mounted) return;

                    messenger.showSnackBar(
                      SnackBar(
                        content: Text('Checkout failed: $e'),
                      ),
                    );
                  } finally {
                    if (mounted) {
                      setState(() {
                        _isLoading = false;
                      });
                    }
                  }
                },
          icon: _isLoading
              ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
              : const Icon(
                  Icons.logout,
                  color: Colors.white,
                  size: 18,
                ),
          label: Text(
            _isLoading ? 'Checking out...' : DummyData.confirmPunchOutButtonText,
            style: AppTextStyles.primaryButton,
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.navy,
            elevation: 0,
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.large,
              vertical: AppSpacing.mediumLarge,
            ),
            shape: const RoundedRectangleBorder(
              borderRadius: AppRadius.mediumRadius,
            ),
          ),
        ),
      ],
    );
  }
}
