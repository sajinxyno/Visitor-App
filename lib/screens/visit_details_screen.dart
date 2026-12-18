import 'package:flutter/material.dart';
import '../data/dummy_data.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_radius.dart';
import '../theme/app_text_styles.dart';
import '../widgets/dashed_box.dart';
import '../widgets/screen_header.dart';
import '../widgets/step_indicator.dart';

class VisitDetailsScreen extends StatefulWidget {
  const VisitDetailsScreen({super.key});

  @override
  State<VisitDetailsScreen> createState() => _VisitDetailsScreenState();
}

class _VisitDetailsScreenState extends State<VisitDetailsScreen> {
  int _selectedDurationIndex = 1; // "1 hour" selected by default
  bool _ocrAutoFillEnabled = true;
  bool _printVisitorBadge = true;

  // Controllers for form fields
  late final TextEditingController _fullNameEnController;
  late final TextEditingController _fullNameArController;
  late final TextEditingController _qidNumberController;
  late final TextEditingController _nationalityController;
  late final TextEditingController _dobController;
  late final TextEditingController _idExpiryController;
  late final TextEditingController _mobileNumberController;
  late final TextEditingController _companyController;

  // Dropdown selected values
  String _selectedVisitorType = DummyData.sampleVisitorType;
  String _selectedOffice = DummyData.sampleOffice;
  String _selectedHost = DummyData.sampleHost;
  String _selectedPurpose = DummyData.samplePurpose;

  @override
  void initState() {
    super.initState();
    _fullNameEnController =
        TextEditingController(text: DummyData.sampleFullNameEn);
    _fullNameArController =
        TextEditingController(text: DummyData.sampleFullNameAr);
    _qidNumberController = TextEditingController(text: DummyData.sampleQid);
    _nationalityController =
        TextEditingController(text: DummyData.sampleNationality);
    _dobController = TextEditingController(text: DummyData.sampleDob);
    _idExpiryController = TextEditingController(text: DummyData.sampleIdExpiry);
    _mobileNumberController =
        TextEditingController(text: DummyData.sampleMobile);
    _companyController = TextEditingController(text: DummyData.sampleCompany);
  }

  @override
  void dispose() {
    _fullNameEnController.dispose();
    _fullNameArController.dispose();
    _qidNumberController.dispose();
    _nationalityController.dispose();
    _dobController.dispose();
    _idExpiryController.dispose();
    _mobileNumberController.dispose();
    _companyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          // Screen Header
          ScreenHeader(
            title: 'Punch In',
            subtitle: 'Main lobby · Desk 1',
            time: '11:04',
            middle: const StepIndicator(
              steps: DummyData.punchInSteps,
              currentStep: 1, // Step 2 (0-indexed: 1) active
            ),
          ),

          // Main Layout Area
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.large),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Left Column Cards
                  SizedBox(
                    width: 340,
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _buildIdDocumentCard(),
                          const SizedBox(height: AppSpacing.regular),
                          _buildLivePhotoCard(),
                          const SizedBox(height: AppSpacing.regular),
                          _buildTemporaryAccessCard(),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(width: AppSpacing.large),

                  // Right Side: Visitor Details Form
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: AppRadius.largeRadius,
                        border: Border.all(color: AppColors.border),
                      ),
                      padding: AppSpacing.paddingCard,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Form Header
                          _buildVisitorDetailsHeader(),
                          const SizedBox(height: AppSpacing.large),

                          // Form Grid (3 Columns)
                          Expanded(
                            child: SingleChildScrollView(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _buildFormGrid(),
                                  const SizedBox(height: AppSpacing.large),
                                  _buildDurationSection(),
                                ],
                              ),
                            ),
                          ),

                          const SizedBox(height: AppSpacing.regular),

                          // Bottom Action Bar
                          _buildBottomActionBar(),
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
  // LEFT COLUMN CARDS
  // ---------------------------------------------------------------------------

  /// 1. ID document card with 2 dashed boxes & OCR toggle switch
  Widget _buildIdDocumentCard() {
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
          // Header: Title & Rescan Action
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'ID document',
                style: AppTextStyles.cardHeading,
              ),
              GestureDetector(
                onTap: () {},
                child: const Text(
                  'Rescan',
                  style: AppTextStyles.link,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.mediumLarge),

          // Dashed Front & Back Boxes
          Row(
            children: [
              Expanded(
                child: DashedBox(
                  borderRadius: AppRadius.regular,
                  color: const Color(0xFFCBD5E1),
                  strokeWidth: 1.5,
                  child: Container(
                    height: 100,
                    padding: const EdgeInsets.symmetric(
                      vertical: AppSpacing.mediumLarge,
                      horizontal: AppSpacing.small,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceSubtle,
                      borderRadius: AppRadius.regularRadius,
                    ),
                    child: const Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.badge_outlined,
                          color: AppColors.textGrey,
                          size: 28,
                        ),
                        SizedBox(height: AppSpacing.small),
                        Text(
                          'QID front · captured',
                          textAlign: TextAlign.center,
                          style: AppTextStyles.smallCaption,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.medium),
              Expanded(
                child: DashedBox(
                  borderRadius: AppRadius.regular,
                  color: const Color(0xFFCBD5E1),
                  strokeWidth: 1.5,
                  child: Container(
                    height: 100,
                    padding: const EdgeInsets.symmetric(
                      vertical: AppSpacing.mediumLarge,
                      horizontal: AppSpacing.small,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceSubtle,
                      borderRadius: AppRadius.regularRadius,
                    ),
                    child: const Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.credit_card_outlined,
                          color: AppColors.textGrey,
                          size: 28,
                        ),
                        SizedBox(height: AppSpacing.small),
                        Text(
                          'QID back · captured',
                          textAlign: TextAlign.center,
                          style: AppTextStyles.smallCaption,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.mediumLarge),

          // OCR Auto-fill Section
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.mediumLarge,
              vertical: AppSpacing.semiMedium,
            ),
            decoration: BoxDecoration(
              color: AppColors.surfaceSubtle,
              borderRadius: AppRadius.regularRadius,
              border: Border.all(color: AppColors.neutralLight),
            ),
            child: Row(
              children: [
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'OCR auto-fill',
                        style: AppTextStyles.cardTitle,
                      ),
                      SizedBox(height: 2),
                      Text(
                        'Optional add-on · reads the ID for you',
                        style: AppTextStyles.smallCaption,
                      ),
                    ],
                  ),
                ),
                Transform.scale(
                  scale: 0.85,
                  child: Switch.adaptive(
                    value: _ocrAutoFillEnabled,
                    activeThumbColor: Colors.white,
                    activeTrackColor: AppColors.primary,
                    inactiveThumbColor: Colors.white,
                    inactiveTrackColor: AppColors.border,
                    onChanged: (val) {
                      setState(() {
                        _ocrAutoFillEnabled = val;
                      });
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// 2. Live photo with automatic checks
  Widget _buildLivePhotoCard() {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.regular),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppRadius.largeRadius,
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Live photo box
          Container(
            width: 90,
            height: 105,
            decoration: BoxDecoration(
              color: AppColors.neutralLight,
              borderRadius: AppRadius.regularRadius,
            ),
            child: const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.camera_alt_outlined,
                  color: AppColors.textGrey,
                  size: 26,
                ),
                SizedBox(height: AppSpacing.xxs),
                Text(
                  'Live photo',
                  style: AppTextStyles.smallCaption,
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.regular),

          // Checklist
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildCheckRow('Not on blacklist'),
                const SizedBox(height: AppSpacing.semiMedium),
                _buildCheckRow('ID valid to 03/2028'),
                const SizedBox(height: AppSpacing.semiMedium),
                _buildCheckRow('Returning visitor · 4 visits'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCheckRow(String text) {
    return Row(
      children: [
        const Icon(
          Icons.check,
          color: AppColors.primary,
          size: 18,
        ),
        const SizedBox(width: AppSpacing.small),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              color: AppColors.textDark,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  /// 3. Temporary access card
  Widget _buildTemporaryAccessCard() {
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
            'Temporary access card',
            style: TextStyle(
              color: AppColors.textDark,
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: AppSpacing.medium),

          // Access Card Pill Box
          Container(
            padding: const EdgeInsets.all(AppSpacing.mediumLarge),
            decoration: BoxDecoration(
              color: AppColors.primaryLight,
              borderRadius: AppRadius.regularRadius,
              border: Border.all(color: AppColors.primary, width: 1.5),
            ),
            child: Row(
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.12),
                    borderRadius: AppRadius.smallRadius,
                  ),
                  child: const Icon(
                    Icons.contactless_outlined,
                    color: AppColors.primary,
                    size: 24,
                  ),
                ),
                const SizedBox(width: AppSpacing.mediumLarge),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        DummyData.sampleBadgeNumber,
                        style: const TextStyle(
                          color: AppColors.primary,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        DummyData.sampleBadgeAccess,
                        style: const TextStyle(
                          color: AppColors.primaryDark,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.mediumLarge),

          // Print Visitor Badge Checkbox
          GestureDetector(
            onTap: () {
              setState(() {
                _printVisitorBadge = !_printVisitorBadge;
              });
            },
            child: Row(
              children: [
                Container(
                  width: 20,
                  height: 20,
                  decoration: BoxDecoration(
                    color: _printVisitorBadge
                        ? AppColors.primary
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(
                      color: _printVisitorBadge
                          ? AppColors.primary
                          : AppColors.border,
                      width: 1.5,
                    ),
                  ),
                  alignment: Alignment.center,
                  child: _printVisitorBadge
                      ? const Icon(
                          Icons.check,
                          size: 14,
                          color: Colors.white,
                        )
                      : null,
                ),
                const SizedBox(width: AppSpacing.semiMedium),
                const Text(
                  'Print visitor badge',
                  style: AppTextStyles.body,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // RIGHT SIDE: VISITOR DETAILS FORM
  // ---------------------------------------------------------------------------

  Widget _buildVisitorDetailsHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          'Visitor details',
          style: AppTextStyles.sectionTitle,
        ),
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.medium,
            vertical: AppSpacing.xxs,
          ),
          decoration: BoxDecoration(
            color: AppColors.primaryLight,
            borderRadius: AppRadius.extraLargeRadius,
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.crop_free,
                size: 15,
                color: AppColors.primary,
              ),
              SizedBox(width: AppSpacing.xxs),
              Text(
                'Filled from Qatar ID — please check',
                style: TextStyle(
                  color: AppColors.primary,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildFormGrid() {
    return Column(
      children: [
        // Row 1
        Row(
          children: [
            Expanded(
              child: _buildFormField(
                label: 'Full name (English)',
                controller: _fullNameEnController,
                isAutoFilled: true,
              ),
            ),
            const SizedBox(width: AppSpacing.regular),
            Expanded(
              child: _buildFormField(
                label: 'Name (Arabic)',
                controller: _fullNameArController,
                isAutoFilled: true,
                textAlign: TextAlign.right,
                textDirection: TextDirection.rtl,
              ),
            ),
            const SizedBox(width: AppSpacing.regular),
            Expanded(
              child: _buildFormField(
                label: 'QID number',
                controller: _qidNumberController,
                isAutoFilled: true,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.mediumLarge),

        // Row 2
        Row(
          children: [
            Expanded(
              child: _buildFormField(
                label: 'Nationality',
                controller: _nationalityController,
                isAutoFilled: true,
              ),
            ),
            const SizedBox(width: AppSpacing.regular),
            Expanded(
              child: _buildFormField(
                label: 'Date of birth',
                controller: _dobController,
                isAutoFilled: true,
              ),
            ),
            const SizedBox(width: AppSpacing.regular),
            Expanded(
              child: _buildFormField(
                label: 'ID expiry',
                controller: _idExpiryController,
                isAutoFilled: true,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.mediumLarge),

        // Row 3
        Row(
          children: [
            Expanded(
              child: _buildFormField(
                label: 'Mobile number',
                controller: _mobileNumberController,
                isAutoFilled: false,
              ),
            ),
            const SizedBox(width: AppSpacing.regular),
            Expanded(
              child: _buildFormField(
                label: 'Company / organisation',
                controller: _companyController,
                isAutoFilled: false,
              ),
            ),
            const SizedBox(width: AppSpacing.regular),
            Expanded(
              child: _buildDropdownField(
                label: 'Visitor type',
                value: _selectedVisitorType,
                items: ['Business meeting', 'Personal visit', 'Contractor', 'VIP'],
                onChanged: (val) {
                  if (val != null) setState(() => _selectedVisitorType = val);
                },
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.mediumLarge),

        // Row 4
        Row(
          children: [
            Expanded(
              child: _buildDropdownField(
                label: 'Office to visit',
                value: _selectedOffice,
                items: [
                  'Gulf Tech Solutions · Fl 7',
                  'Al Noor Legal · Fl 12',
                  'Doha Capital · Fl 15',
                ],
                onChanged: (val) {
                  if (val != null) setState(() => _selectedOffice = val);
                },
              ),
            ),
            const SizedBox(width: AppSpacing.regular),
            Expanded(
              child: _buildDropdownField(
                label: 'Meeting with (host)',
                value: _selectedHost,
                items: ['Omar Farouk', 'Sara Haddad', 'Khalid Al-Sulaiti'],
                onChanged: (val) {
                  if (val != null) setState(() => _selectedHost = val);
                },
              ),
            ),
            const SizedBox(width: AppSpacing.regular),
            Expanded(
              child: _buildDropdownField(
                label: 'Purpose of visit',
                value: _selectedPurpose,
                items: ['Project meeting', 'Interview', 'Delivery', 'Maintenance'],
                onChanged: (val) {
                  if (val != null) setState(() => _selectedPurpose = val);
                },
              ),
            ),
          ],
        ),
      ],
    );
  }

  /// Text Input Field (Auto-filled style vs Normal style)
  Widget _buildFormField({
    required String label,
    required TextEditingController controller,
    bool isAutoFilled = false,
    TextAlign textAlign = TextAlign.left,
    TextDirection? textDirection,
  }) {
    // Auto-filled style: subtle mint background with soft teal border
    final backgroundColor =
        isAutoFilled ? const Color(0xFFEDF6F5) : Colors.white;
    final borderColor = isAutoFilled
        ? AppColors.primary.withValues(alpha: 0.35)
        : AppColors.border;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextStyles.body,
        ),
        const SizedBox(height: AppSpacing.xxs),
        Container(
          height: 46,
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: AppRadius.mediumRadius,
            border: Border.all(color: borderColor, width: 1),
          ),
          child: TextField(
            controller: controller,
            textAlign: textAlign,
            textDirection: textDirection,
            style: TextStyle(
              color: AppColors.textDark,
              fontSize: 14,
              fontWeight: isAutoFilled ? FontWeight.bold : FontWeight.w600,
            ),
            decoration: const InputDecoration(
              contentPadding:
                  EdgeInsets.symmetric(horizontal: AppSpacing.mediumLarge, vertical: AppSpacing.medium),
              border: InputBorder.none,
              isDense: true,
            ),
          ),
        ),
      ],
    );
  }

  /// Dropdown Field Widget
  Widget _buildDropdownField({
    required String label,
    required String value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextStyles.body,
        ),
        const SizedBox(height: AppSpacing.xxs),
        Container(
          height: 46,
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.mediumLarge),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: AppRadius.mediumRadius,
            border: Border.all(color: AppColors.border, width: 1),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: items.contains(value) ? value : items.first,
              icon: const Icon(
                Icons.keyboard_arrow_down,
                color: AppColors.textGrey,
                size: 20,
              ),
              isExpanded: true,
              style: const TextStyle(
                color: AppColors.textDark,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
              onChanged: onChanged,
              items: items.map<DropdownMenuItem<String>>((String item) {
                return DropdownMenuItem<String>(
                  value: item,
                  child: Text(
                    item,
                    overflow: TextOverflow.ellipsis,
                  ),
                );
              }).toList(),
            ),
          ),
        ),
      ],
    );
  }

  /// Expected Duration Chips Section
  Widget _buildDurationSection() {
    final options = DummyData.visitDurationOptions;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Expected duration',
          style: AppTextStyles.body,
        ),
        const SizedBox(height: AppSpacing.semiMedium),
        Wrap(
          spacing: AppSpacing.semiMedium,
          runSpacing: AppSpacing.semiMedium,
          children: List.generate(options.length, (index) {
            final isSelected = index == _selectedDurationIndex;
            return GestureDetector(
              onTap: () {
                setState(() {
                  _selectedDurationIndex = index;
                });
              },
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 18, vertical: AppSpacing.semiMedium),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primary : Colors.white,
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(
                    color: isSelected ? AppColors.primary : AppColors.border,
                    width: 1,
                  ),
                ),
                child: Text(
                  options[index],
                  style: TextStyle(
                    color: isSelected ? Colors.white : AppColors.textDark,
                    fontSize: 13,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                  ),
                ),
              ),
            );
          }),
        ),
      ],
    );
  }

  /// Bottom Action Bar: Approval notice & Action buttons
  Widget _buildBottomActionBar() {
    return Row(
      children: [
        // Approval notice text
        const Icon(
          Icons.check,
          color: AppColors.primary,
          size: 18,
        ),
        const SizedBox(width: AppSpacing.small),
        const Text(
          'Walk-in · Omar Farouk will be asked to approve',
          style: AppTextStyles.link,
        ),

        const Spacer(),

        // Cancel Button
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

        // Confirm Punch In Button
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
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.login,
                color: Colors.white,
                size: 18,
              ),
              SizedBox(width: AppSpacing.small),
              Text(
                'Confirm Punch In · 11:04',
                style: AppTextStyles.primaryButton,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
