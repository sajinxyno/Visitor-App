import 'package:flutter/material.dart';
import '../data/dummy_data.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_radius.dart';
import '../theme/app_text_styles.dart';
import '../widgets/dashed_box.dart';
import '../widgets/screen_header.dart';
import '../widgets/step_indicator.dart';
import 'punch_in_success_screen.dart';
import 'package:visitor_app/screens/id_camera_screen.dart';
import 'package:camera/camera.dart';
import 'dart:io';
import '../services/id_ocr_service.dart';
import '../services/id_text_parser.dart';
import 'package:image_picker/image_picker.dart';




class VisitDetailsScreen extends StatefulWidget {
  const VisitDetailsScreen({super.key});



  @override
  State<VisitDetailsScreen> createState() => _VisitDetailsScreenState();
}

class _VisitDetailsScreenState extends State<VisitDetailsScreen> {
  int _selectedDurationIndex = 1; // "1 hour" selected by default
  bool _ocrAutoFillEnabled = true;
  bool _printVisitorBadge = true;
  XFile? _frontIdImage;
  XFile? _backIdImage;

  Future<void> _chooseIdFromGallery() async {
    final ImagePicker picker = ImagePicker();

    final image = await picker.pickImage(
      source: ImageSource.gallery,
    );

    if (image == null || !mounted) return;

    setState(() {
      _frontIdImage = image;
      _isFrontCaptured = true;
    });

    await _processOcr();
  }


  Future<void> _processOcr() async {
    if (_frontIdImage == null) return;

    try {
      final ocrService = IdOcrService();
      final StringBuffer combinedTextBuffer = StringBuffer();

      // Extract text from front image
      final frontText = await ocrService.extractText(_frontIdImage!.path);
      combinedTextBuffer.writeln(frontText);

      // Extract text from back image if document type is not Passport and back photo exists
      if (_selectedIdType != 'Passport' && _backIdImage != null) {
        final backText = await ocrService.extractText(_backIdImage!.path);
        combinedTextBuffer.writeln(backText);
      }

      final fullText = combinedTextBuffer.toString().trim();

      debugPrint('========== OCR RESULT ==========');
      debugPrint(fullText);

      final extractedData = IdTextParser.parse(fullText);

      debugPrint('========== PARSED DATA ==========');
      debugPrint('English Name: ${extractedData.fullNameEnglish}');
      debugPrint('Arabic Name: ${extractedData.fullNameArabic}');
      debugPrint('ID Number: ${extractedData.idNumber}');
      debugPrint('Nationality: ${extractedData.nationality}');
      debugPrint('Date of Birth: ${extractedData.dateOfBirth}');
      debugPrint('Expiry Date: ${extractedData.expiryDate}');

      if (!mounted) return;

      if (_ocrAutoFillEnabled) {
        _populateFormWithOcr(extractedData);
      } else {
        _showOcrResultNotification(extractedData);
      }
    } catch (e) {
      debugPrint('OCR ERROR: $e');
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('OCR processing failed: $e')),
      );
    }
  }

  void _populateFormWithOcr(IdExtractedData data) {
    final hasExtractedData = [
      data.fullNameEnglish,
      data.fullNameArabic,
      data.idNumber,
      data.nationality,
      data.dateOfBirth,
      data.expiryDate,
    ].any((value) => value != null && value.trim().isNotEmpty);

    if (!hasExtractedData) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'No ID information detected. Please try scanning again.',
          ),
        ),
      );
      return;
    }

    setState(() {
      if (data.fullNameEnglish?.trim().isNotEmpty == true) {
        _fullNameEnController.text = data.fullNameEnglish!.trim();
      }

      if (data.fullNameArabic?.trim().isNotEmpty == true) {
        _fullNameArController.text = data.fullNameArabic!.trim();
      }

      if (data.idNumber?.trim().isNotEmpty == true) {
        _qidNumberController.text = data.idNumber!.trim();
      }

      if (data.nationality?.trim().isNotEmpty == true) {
        _nationalityController.text = data.nationality!.trim();
      }

      if (data.dateOfBirth?.trim().isNotEmpty == true) {
        _dobController.text = data.dateOfBirth!.trim();
      }

      if (data.expiryDate?.trim().isNotEmpty == true) {
        _idExpiryController.text = data.expiryDate!.trim();
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('ID information extracted. Please review the form.'),
      ),
    );
  }

  void _showOcrResultNotification(IdExtractedData data) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('OCR Extracted Data'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Auto-fill is currently disabled. Below is the data read from the document:',
                  style: TextStyle(fontSize: 13, color: AppColors.textGrey),
                ),
                const SizedBox(height: AppSpacing.medium),
                _buildOcrDetailRow('English Name', data.fullNameEnglish),
                _buildOcrDetailRow('Arabic Name', data.fullNameArabic),
                _buildOcrDetailRow('ID Number', data.idNumber),
                _buildOcrDetailRow('Nationality', data.nationality),
                _buildOcrDetailRow('Date of Birth', data.dateOfBirth),
                _buildOcrDetailRow('Expiry Date', data.expiryDate),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Close'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                _populateFormWithOcr(data);
              },
              style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
              child: const Text('Apply to Form'),
            ),
          ],
        );
      },
    );
  }

  Widget _buildOcrDetailRow(String label, String? value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 110,
            child: Text(
              '$label:',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
            ),
          ),
          Expanded(
            child: Text(
              (value != null && value.isNotEmpty) ? value : 'Not detected',
              style: TextStyle(
                fontSize: 13,
                color: (value != null && value.isNotEmpty)
                    ? AppColors.textDark
                    : AppColors.textGrey,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Opens IdCameraScreen and receives the photo when the user taps Use Photo.
  Future<XFile?> _openIdCamera() async {
    final image = await Navigator.push<XFile>(
      context,
      MaterialPageRoute(
        builder: (context) => const IdCameraScreen(),
      ),
    );

    return image;
  }

  Future<void> _captureIdDocuments() async {
    if (_isScanning) return;

    setState(() {
      _isScanning = true;
    });

    try {
      // Capture front image.
      if (_frontIdImage == null) {
        final frontImage = await _openIdCamera();

        if (!mounted || frontImage == null) {
          setState(() => _isScanning = false);
          return;
        }

        setState(() {
          _frontIdImage = frontImage;
          _isFrontCaptured = true;
        });
      }

      // Passport requires only the front page.
      if (_selectedIdType == 'Passport') {
        await _processOcr();
        return;
      }

      // Capture back image for other document types.
      if (_backIdImage == null) {
        final backImage = await _openIdCamera();

        if (!mounted || backImage == null) {
          setState(() => _isScanning = false);
          return;
        }

        setState(() {
          _backIdImage = backImage;
          _isBackCaptured = true;
        });
      }

      // Process combined OCR text after both sides are captured.
      await _processOcr();

    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('ID capture failed: $e')),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isScanning = false;
        });
      }
    }
  }

  // ID Document scanning & selection state
  String _selectedIdType = DummyData.idTypes[0]; // 'Qatar ID'
  bool _isScanning = false;
  bool _isFrontCaptured = false;
  bool _isBackCaptured = false;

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
    _fullNameEnController = TextEditingController();
    _fullNameArController = TextEditingController();
    _qidNumberController = TextEditingController();
    _nationalityController = TextEditingController();
    _dobController = TextEditingController();
    _idExpiryController = TextEditingController();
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
              currentStep: 0, // Step 1 (0-indexed: 0) active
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
    final requiresBack = _selectedIdType != 'Passport';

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
          // Header: Title & Scan Action Button
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'ID document',
                style: AppTextStyles.cardHeading,
              ),
              GestureDetector(
                onTap: _captureIdDocuments,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (_isScanning) ...[
                      const SizedBox(
                        width: 12,
                        height: 12,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: AppColors.primary,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.xs),
                    ] else ...[
                      const Icon(
                        Icons.document_scanner_outlined,
                        size: 16,
                        color: AppColors.primary,
                      ),
                      const SizedBox(width: 4),
                    ],
                    Text(
                      _isScanning ? 'Scanning...' : 'Scan',
                      style: AppTextStyles.link,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.medium),

          // ID Document Type Dropdown Selector
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Document type',
                style: AppTextStyles.caption,
              ),
              const SizedBox(height: 4),
              Container(
                height: 40,
                padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.medium),
                decoration: BoxDecoration(
                  color: AppColors.background,
                  borderRadius: AppRadius.smallRadius,
                  border: Border.all(color: AppColors.border),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: DummyData.idTypes.contains(_selectedIdType)
                        ? _selectedIdType
                        : DummyData.idTypes.first,
                    icon: const Icon(
                      Icons.keyboard_arrow_down,
                      color: AppColors.textGrey,
                      size: 18,
                    ),
                    isExpanded: true,
                    style: const TextStyle(
                      color: AppColors.textDark,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                    onChanged: (String? newValue) {
                      if (newValue != null && newValue != _selectedIdType) {
                        setState(() {
                          _selectedIdType = newValue;

                          // Clear previously captured images.
                          _frontIdImage = null;
                          _backIdImage = null;

                          // Reset capture status.
                          _isFrontCaptured = false;
                          _isBackCaptured = false;

                          // Clear previous document's form values
                          _fullNameEnController.clear();
                          _fullNameArController.clear();
                          _qidNumberController.clear();
                          _nationalityController.clear();
                          _dobController.clear();
                          _idExpiryController.clear();
                        });
                      }
                    },
                    items: DummyData.idTypes
                        .map<DropdownMenuItem<String>>((String type) {
                      return DropdownMenuItem<String>(
                        value: type,
                        child: Text(type),
                      );
                    }).toList(),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.mediumLarge),

          // Dashed Front & Back Capture Boxes
          Row(
            children: [
              // Front Capture Box
              Expanded(
                child: DashedBox(
                  borderRadius: AppRadius.regular,
                  color: _isFrontCaptured
                      ? AppColors.primary
                      : const Color(0xFFCBD5E1),
                  strokeWidth: 1.5,
                  child: Container(
                    height: 100,
                    decoration: BoxDecoration(
                      color: _isFrontCaptured
                          ? AppColors.primaryLight.withValues(alpha: 0.3)
                          : AppColors.surfaceSubtle,
                      borderRadius: AppRadius.regularRadius,
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: _frontIdImage != null
                        ? Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.file(
                          File(_frontIdImage!.path),
                          fit: BoxFit.cover,
                        ),
                        Positioned(
                          bottom: 0,
                          left: 0,
                          right: 0,
                          child: Container(
                            color: Colors.black54,
                            padding: const EdgeInsets.symmetric(vertical: 4),
                            child: const Text(
                              'Front captured',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ],
                    )
                        : Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          _selectedIdType == 'Passport'
                              ? Icons.menu_book_outlined
                              : Icons.badge_outlined,
                          color: AppColors.textGrey,
                          size: 26,
                        ),
                        const SizedBox(height: AppSpacing.small),
                        Text(
                          _selectedIdType == 'Passport'
                              ? 'Scan photo page'
                              : 'Scan front side',
                          textAlign: TextAlign.center,
                          style: AppTextStyles.smallCaption,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              // Back Capture Box (Only if document type requires back side)
              // Back Capture Box
              if (requiresBack) ...[
                const SizedBox(width: AppSpacing.medium),
                Expanded(
                  child: DashedBox(
                    borderRadius: AppRadius.regular,
                    color: _isBackCaptured
                        ? AppColors.primary
                        : const Color(0xFFCBD5E1),
                    strokeWidth: 1.5,
                    child: Container(
                      height: 100,
                      decoration: BoxDecoration(
                        color: _isBackCaptured
                            ? AppColors.primaryLight.withValues(alpha: 0.3)
                            : AppColors.surfaceSubtle,
                        borderRadius: AppRadius.regularRadius,
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: _backIdImage != null
                          ? Stack(
                        fit: StackFit.expand,
                        children: [
                          Image.file(
                            File(_backIdImage!.path),
                            fit: BoxFit.cover,
                          ),
                          Positioned(
                            bottom: 0,
                            left: 0,
                            right: 0,
                            child: Container(
                              color: Colors.black54,
                              padding: const EdgeInsets.symmetric(vertical: 4),
                              child: const Text(
                                'Back captured',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ],
                      )
                          : Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.credit_card_outlined,
                            color: AppColors.textGrey,
                            size: 26,
                          ),
                          const SizedBox(height: AppSpacing.small),
                          Text(
                            'Scan back side',
                            textAlign: TextAlign.center,
                            style: AppTextStyles.smallCaption,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
  ],),
          const SizedBox(height: AppSpacing.mediumLarge),
          const SizedBox(height: AppSpacing.medium),

// Choose ID image from Gallery
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: _chooseIdFromGallery,
              icon: const Icon(Icons.photo_library_outlined),
              label: const Text('Choose ID Image from Gallery'),
            ),
          ),

          const SizedBox(height: AppSpacing.mediumLarge),

// OCR Auto-fill Section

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
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.crop_free,
                size: 15,
                color: AppColors.primary,
              ),
              const SizedBox(width: AppSpacing.xxs),
              Text(
                'Filled from $_selectedIdType — please check',
                style: const TextStyle(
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
                label: 'National ID',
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
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const PunchInSuccessScreen(),
              ),
            );
          },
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
