import 'package:flutter/material.dart';
import '../data/dummy_data.dart';
import '../theme/app_colors.dart';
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
              padding: const EdgeInsets.all(20),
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
                          const SizedBox(height: 16),
                          _buildLivePhotoCard(),
                          const SizedBox(height: 16),
                          _buildTemporaryAccessCard(),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(width: 20),

                  // Right Side: Visitor Details Form
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.border),
                      ),
                      padding: const EdgeInsets.all(22),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Form Header
                          _buildVisitorDetailsHeader(),
                          const SizedBox(height: 20),

                          // Form Grid (3 Columns)
                          Expanded(
                            child: SingleChildScrollView(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _buildFormGrid(),
                                  const SizedBox(height: 20),
                                  _buildDurationSection(),
                                ],
                              ),
                            ),
                          ),

                          const SizedBox(height: 16),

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
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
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
                style: TextStyle(
                  color: AppColors.textDark,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              GestureDetector(
                onTap: () {},
                child: const Text(
                  'Rescan',
                  style: TextStyle(
                    color: AppColors.primary,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),

          // Dashed Front & Back Boxes
          Row(
            children: [
              Expanded(
                child: DashedBox(
                  borderRadius: 12,
                  color: const Color(0xFFCBD5E1),
                  strokeWidth: 1.5,
                  child: Container(
                    height: 100,
                    padding: const EdgeInsets.symmetric(
                        vertical: 14, horizontal: 8),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF8FAFC),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.badge_outlined,
                          color: AppColors.textGrey,
                          size: 28,
                        ),
                        SizedBox(height: 8),
                        Text(
                          'QID front · captured',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: AppColors.textGrey,
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: DashedBox(
                  borderRadius: 12,
                  color: const Color(0xFFCBD5E1),
                  strokeWidth: 1.5,
                  child: Container(
                    height: 100,
                    padding: const EdgeInsets.symmetric(
                        vertical: 14, horizontal: 8),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF8FAFC),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.credit_card_outlined,
                          color: AppColors.textGrey,
                          size: 28,
                        ),
                        SizedBox(height: 8),
                        Text(
                          'QID back · captured',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: AppColors.textGrey,
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),

          // OCR Auto-fill Section
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: const Color(0xFFF8FAFC),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFF1F5F9)),
            ),
            child: Row(
              children: [
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'OCR auto-fill',
                        style: TextStyle(
                          color: AppColors.textDark,
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        'Optional add-on · reads the ID for you',
                        style: TextStyle(
                          color: AppColors.textGrey,
                          fontSize: 11,
                        ),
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
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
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
              color: const Color(0xFFF1F5F9),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.camera_alt_outlined,
                  color: AppColors.textGrey,
                  size: 26,
                ),
                SizedBox(height: 6),
                Text(
                  'Live photo',
                  style: TextStyle(
                    color: AppColors.textGrey,
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),

          // Checklist
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildCheckRow('Not on blacklist'),
                const SizedBox(height: 10),
                _buildCheckRow('ID valid to 03/2028'),
                const SizedBox(height: 10),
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
        const SizedBox(width: 8),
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
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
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
          const SizedBox(height: 12),

          // Access Card Pill Box
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.primaryLight,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.primary, width: 1.5),
            ),
            child: Row(
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    Icons.contactless_outlined,
                    color: AppColors.primary,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 14),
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
          const SizedBox(height: 14),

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
                const SizedBox(width: 10),
                const Text(
                  'Print visitor badge',
                  style: TextStyle(
                    color: AppColors.textDark,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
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
          style: TextStyle(
            color: AppColors.textDark,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: AppColors.primaryLight,
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.crop_free,
                size: 15,
                color: AppColors.primary,
              ),
              SizedBox(width: 6),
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
            const SizedBox(width: 16),
            Expanded(
              child: _buildFormField(
                label: 'Name (Arabic)',
                controller: _fullNameArController,
                isAutoFilled: true,
                textAlign: TextAlign.right,
                textDirection: TextDirection.rtl,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildFormField(
                label: 'QID number',
                controller: _qidNumberController,
                isAutoFilled: true,
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),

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
            const SizedBox(width: 16),
            Expanded(
              child: _buildFormField(
                label: 'Date of birth',
                controller: _dobController,
                isAutoFilled: true,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildFormField(
                label: 'ID expiry',
                controller: _idExpiryController,
                isAutoFilled: true,
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),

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
            const SizedBox(width: 16),
            Expanded(
              child: _buildFormField(
                label: 'Company / organisation',
                controller: _companyController,
                isAutoFilled: false,
              ),
            ),
            const SizedBox(width: 16),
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
        const SizedBox(height: 14),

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
            const SizedBox(width: 16),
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
            const SizedBox(width: 16),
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
          style: const TextStyle(
            color: AppColors.textDark,
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 6),
        Container(
          height: 46,
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(10),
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
                  EdgeInsets.symmetric(horizontal: 14, vertical: 12),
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
          style: const TextStyle(
            color: AppColors.textDark,
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 6),
        Container(
          height: 46,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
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
          style: TextStyle(
            color: AppColors.textDark,
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 10,
          runSpacing: 10,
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
                    const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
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
        const SizedBox(width: 8),
        const Text(
          'Walk-in · Omar Farouk will be asked to approve',
          style: TextStyle(
            color: AppColors.primary,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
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
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          ),
          child: const Text(
            'Cancel',
            style: TextStyle(
              color: AppColors.textDark,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        const SizedBox(width: 12),

        // Confirm Punch In Button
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
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.login,
                color: Colors.white,
                size: 18,
              ),
              SizedBox(width: 8),
              Text(
                'Confirm Punch In · 11:04',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
