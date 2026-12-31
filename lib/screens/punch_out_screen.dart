
import 'package:flutter/material.dart';
import '../data/dummy_data.dart';
import '../models/visitor_visit.dart';
import '../services/home_service.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_radius.dart';
import '../theme/app_text_styles.dart';
import '../widgets/screen_header.dart';
import '../services/nfc_service.dart';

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

  final ScrollController _detailsScrollController = ScrollController();

  bool _isCardReturned = true;
  bool _isIdReturned = true;
  int _selectedRating = 4;
  String? _selectedWatchlistLevel;
  bool _isLoading = false;
  bool _isNfcScanning = false;
  String? _scannedNfcCardId;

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
    _detailsScrollController.dispose();
    super.dispose();
  }

  Future<void> _scanNfcCard() async {
    if (_isNfcScanning) return;

    setState(() {
      _isNfcScanning = true;
    });

    try {
      final cardId = await NfcService().scanCard();

      if (!mounted) return;

      setState(() {
        _scannedNfcCardId = cardId;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('NFC card scanned successfully'),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('NFC scanning failed: $e'),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isNfcScanning = false;
        });
      }
    }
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

          // Main Content Layout
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final isSmall = constraints.maxWidth < 950;
                final leftWidth = isSmall ? 300.0 : 360.0;
                final gap = isSmall ? AppSpacing.medium : AppSpacing.large;

                return Padding(
                  padding: EdgeInsets.all(isSmall ? AppSpacing.medium : AppSpacing.large),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Left Column
                      SizedBox(
                        width: leftWidth,
                        child: Column(
                          children: [
                            Expanded(child: _buildCardReaderPanel()),
                            const SizedBox(height: AppSpacing.mediumLarge),
                            _buildQuickScanButtons(),
                            const SizedBox(height: AppSpacing.mediumLarge),
                            _buildSearchInputBox(),
                          ],
                        ),
                      ),

                      SizedBox(width: gap),

                      // Right Column
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            color: AppColors.surface,
                            borderRadius: AppRadius.largeRadius,
                            border: Border.all(color: AppColors.border),
                          ),
                          padding: EdgeInsets.all(
                            isSmall ? AppSpacing.large : AppSpacing.extraLarge,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                          // Scrollable Visitor Details
                          Expanded(
                            child: Scrollbar(
                              controller: _detailsScrollController,
                              thumbVisibility: true,
                              child: SingleChildScrollView(
                                controller: _detailsScrollController,
                                child: Column(
                                  crossAxisAlignment:
                                  CrossAxisAlignment.start,
                                  children: [
                                    _buildDetectedVisitorHeader(),
                                    const SizedBox(
                                      height: AppSpacing.large,
                                    ),

                                    _buildVisitSummaryRow(),
                                    const SizedBox(
                                      height: AppSpacing.large,
                                    ),

                                    _buildTimeOnPremisesRow(),
                                    const SizedBox(
                                      height: AppSpacing.large,
                                    ),

                                    _buildCardReturnSection(),
                                    const SizedBox(
                                      height: AppSpacing.large,
                                    ),

                                    _buildIdReturnSection(),
                                    const SizedBox(
                                      height: AppSpacing.large,
                                    ),

                                    _buildVisitorRatingRow(),
                                    const SizedBox(
                                      height: AppSpacing.large,
                                    ),

                                    _buildExitCommentSection(),
                                  ],
                                ),
                              ),
                            ),
                          ),

                          // Fixed Bottom Action Buttons
                          const SizedBox(height: AppSpacing.medium),
                          const Divider(
                            color: AppColors.border,
                            height: 1,
                          ),
                          const SizedBox(height: AppSpacing.medium),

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
          const SizedBox(height: AppSpacing.large),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: _isNfcScanning ? null : _scanNfcCard,
              icon: _isNfcScanning
                  ? const SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: AppColors.darkNavy,
                ),
              )
                  : const Icon(Icons.nfc),
              label: Text(
                _isNfcScanning ? 'Scanning...' : 'Scan NFC Card',
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: AppColors.darkNavy,
                elevation: 0,
                padding: const EdgeInsets.symmetric(
                  vertical: AppSpacing.medium,
                ),
                shape: const RoundedRectangleBorder(
                  borderRadius: AppRadius.mediumRadius,
                ),
              ),
            ),
          ),

          if (_scannedNfcCardId != null) ...[
            const SizedBox(height: AppSpacing.medium),
            Text(
              'Scanned Card ID',
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 12,
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
            SelectableText(
              _scannedNfcCardId!,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],

          const Spacer(),
        ],
      ),
    );
  }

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
              side: const BorderSide(
                color: AppColors.border,
                width: 1.5,
              ),
              shape: const RoundedRectangleBorder(
                borderRadius: AppRadius.mediumRadius,
              ),
              padding: const EdgeInsets.symmetric(
                vertical: AppSpacing.medium,
              ),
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
              side: const BorderSide(
                color: AppColors.border,
                width: 1.5,
              ),
              shape: const RoundedRectangleBorder(
                borderRadius: AppRadius.mediumRadius,
              ),
              padding: const EdgeInsets.symmetric(
                vertical: AppSpacing.medium,
              ),
            ),
          ),
        ),
      ],
    );
  }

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
          contentPadding: EdgeInsets.symmetric(
            vertical: AppSpacing.medium,
          ),
          border: InputBorder.none,
          isDense: true,
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // RIGHT COLUMN WIDGETS
  // ---------------------------------------------------------------------------

  Widget _buildDetectedVisitorHeader() {
    final v = widget.visitor;

    final name = v?.visitorName.isNotEmpty == true
        ? v!.visitorName
        : DummyData.sampleFullNameEn;

    final company = v?.visitorCompany.isNotEmpty == true
        ? v!.visitorCompany
        : 'Qatar Logistics';

    final cardNo = v?.cardNumber.isNotEmpty == true
        ? v!.cardNumber
        : '284••••312';

    final purpose = v?.purpose.isNotEmpty == true
        ? v!.purpose
        : 'Business meeting';

    final initials = v?.visitorName.isNotEmpty == true
        ? v!.visitorName
        .split(' ')
        .map((s) => s.isNotEmpty ? s[0] : '')
        .take(2)
        .join()
        .toUpperCase()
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

  Widget _buildVisitSummaryRow() {
    final v = widget.visitor;

    final hostName = v?.hostName.isNotEmpty == true
        ? v!.hostName
        : DummyData.sampleHostName;

    final tenantFloor = v != null && v.tenantName.isNotEmpty
        ? '${v.tenantName} · Floor ${v.floor}'
        : 'Al Noor Legal · Floor 12';

    final punchInTime = v?.punchInTime.isNotEmpty == true
        ? v!.punchInTime
        : DummyData.samplePunchedInTime;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.medium),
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
          Container(
            height: 36,
            width: 1,
            color: AppColors.border,
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(
                left: AppSpacing.medium,
              ),
              child: _buildSummaryColumn(
                label: 'Punch in',
                title: punchInTime,
                subtitle: 'Desk 1 · Maria R.',
              ),
            ),
          ),
          Container(
            height: 36,
            width: 1,
            color: AppColors.border,
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(
                left: AppSpacing.medium,
              ),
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

  Widget _buildTimeOnPremisesRow() {
    final v = widget.visitor;

    final timeInside = v != null
        ? v.timeInside
        : DummyData.sampleTotalTimeOnPremises;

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
            Expanded(
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    _isCardReturned = true;
                  });
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: AppSpacing.medium,
                  ),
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
            Expanded(
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    _isCardReturned = false;
                  });
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: AppSpacing.medium,
                  ),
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
            Expanded(
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    _isIdReturned = true;
                  });
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: AppSpacing.medium,
                  ),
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
            Expanded(
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    _isIdReturned = false;
                  });
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: AppSpacing.medium,
                  ),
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
            contentPadding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.medium,
              vertical: AppSpacing.small,
            ),
            border: OutlineInputBorder(
              borderRadius: AppRadius.mediumRadius,
              borderSide: const BorderSide(
                color: AppColors.border,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: AppRadius.mediumRadius,
              borderSide: const BorderSide(
                color: AppColors.border,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: AppRadius.mediumRadius,
              borderSide: const BorderSide(
                color: AppColors.primary,
                width: 1.5,
              ),
            ),
          ),
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // VISITOR RATING
  // ---------------------------------------------------------------------------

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

        Row(
          children: List.generate(5, (index) {
            final starNumber = index + 1;
            final isFilled = starNumber <= _selectedRating;

            return GestureDetector(
              onTap: () {
                setState(() {
                  _selectedRating = starNumber;

                  if (_selectedRating > 3) {
                    _selectedWatchlistLevel = null;
                  }
                });
              },
              child: Container(
                width: 36,
                height: 36,
                margin: const EdgeInsets.only(
                  right: AppSpacing.small,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: AppRadius.smallRadius,
                  border: Border.all(color: AppColors.border),
                ),
                alignment: Alignment.center,
                child: Icon(
                  isFilled ? Icons.star : Icons.star_border,
                  color: isFilled
                      ? AppColors.warningAmber
                      : AppColors.border,
                  size: 20,
                ),
              ),
            );
          }),
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // WATCHLIST
  // ---------------------------------------------------------------------------

  void _showWatchlistDialog() {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Add to Watchlist'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              RadioListTile<String>(
                title: const Text('Deny Entry'),
                value: 'deny_entry',
                groupValue: _selectedWatchlistLevel,
                onChanged: (value) {
                  setState(() {
                    _selectedWatchlistLevel = value;
                  });
                  Navigator.pop(dialogContext);
                },
              ),
              RadioListTile<String>(
                title: const Text('Supervisor Check'),
                value: 'supervisor_check',
                groupValue: _selectedWatchlistLevel,
                onChanged: (value) {
                  setState(() {
                    _selectedWatchlistLevel = value;
                  });
                  Navigator.pop(dialogContext);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _submitWatchlist() async {
    if (_selectedWatchlistLevel == null || _selectedRating > 3) {
      return;
    }

    final visitId = widget.visitor?.id;

    if (visitId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Visit ID is missing'),
        ),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    final messenger = ScaffoldMessenger.of(context);

    try {
      final body = {
        'level': _selectedWatchlistLevel,
        'exit_rating': _selectedRating,
        'exit_comment': _commentController.text.trim(),
        'expires_on': null,
      };

      await _homeService.addToWatchlist(
        visitId: visitId,
        body: body,
      );

      if (!mounted) return;

      messenger.showSnackBar(
        const SnackBar(
          content: Text('Visitor added to watchlist successfully'),
        ),
      );

      setState(() {
        _selectedWatchlistLevel = null;
      });
    } catch (e) {
      if (!mounted) return;

      messenger.showSnackBar(
        SnackBar(
          content: Text('Failed to add visitor to watchlist: $e'),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  // ---------------------------------------------------------------------------
  // BOTTOM ACTION BUTTONS
  // ---------------------------------------------------------------------------

  Widget _buildBottomActionButtons(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          // Cancel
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
            'Cancel',
            style: AppTextStyles.secondaryButton,
          ),
        ),

        const SizedBox(width: AppSpacing.medium),

        // Add to Watchlist
        ElevatedButton.icon(
          onPressed: _isLoading || _selectedRating > 3
              ? null
              : _selectedWatchlistLevel == null
              ? _showWatchlistDialog
              : _submitWatchlist,
          icon: const Icon(
            Icons.playlist_add,
            size: 18,
          ),
          label: const Text('Add to Watchlist'),
          style: ElevatedButton.styleFrom(
            foregroundColor: Colors.white,
            backgroundColor: AppColors.danger,
            disabledForegroundColor: AppColors.textGrey,
            disabledBackgroundColor: AppColors.surfaceSubtle,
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

        const SizedBox(width: AppSpacing.medium),

        // Confirm Punch Out
        ElevatedButton.icon(
          onPressed: _isLoading
              ? null
              : () async {
            final visitId = widget.visitor?.id;

            if (visitId == null) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Visit ID is missing'),
                ),
              );
              return;
            }

            setState(() {
              _isLoading = true;
            });

            final messenger = ScaffoldMessenger.of(context);
            final nav = Navigator.of(context);

            try {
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
                  content: Text(
                    'Visitor checked out successfully',
                  ),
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
            _isLoading
                ? 'Checking out...'
                : DummyData.confirmPunchOutButtonText,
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
      ),
    );
  }
}
