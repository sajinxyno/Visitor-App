import 'package:flutter/material.dart';
import '../data/dummy_data.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_radius.dart';
import '../theme/app_text_styles.dart';
import '../widgets/automatic_checks_card.dart';
import '../widgets/dashed_box.dart';
import '../widgets/screen_header.dart';
import '../widgets/step_indicator.dart';

class ScanIdScreen extends StatefulWidget {
  const ScanIdScreen({super.key});

  @override
  State<ScanIdScreen> createState() => _ScanIdScreenState();
}

class _ScanIdScreenState extends State<ScanIdScreen> {
  int _selectedIdTypeIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          // Header Bar with Step Indicator
          ScreenHeader(
            title: 'Punch In',
            subtitle: 'Main lobby · Desk 1',
            time: '11:03',
            middle: const StepIndicator(
              steps: DummyData.punchInSteps,
              currentStep: 0,
            ),
          ),

          // Main Body Content
          Expanded(
            child: Padding(
              padding: AppSpacing.paddingScreen,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Left Scanner Box (Main Content Area)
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
                          // ID Type Selector Pills
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: List.generate(
                                DummyData.idTypes.length,
                                (index) => _buildIdTypePill(
                                  index: index,
                                  label: DummyData.idTypes[index],
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: AppSpacing.large),

                          // Scanner Dashed Box Area
                          Expanded(
                            child: DashedBox(
                              borderRadius: AppRadius.semiLarge,
                              color: const Color(0xFFCBD5E1),
                              child: Container(
                                width: double.infinity,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: AppSpacing.screen,
                                  vertical: AppSpacing.extraLarge,
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    // ID Graphic Illustration
                                    _buildIdGraphicIllustration(),
                                    const SizedBox(height: AppSpacing.extraLarge),

                                    // Neatly Formatted Title Text (No Overlap)
                                    const Text(
                                      DummyData.placeIdTitle,
                                      textAlign: TextAlign.center,
                                      style: AppTextStyles.screenTitle,
                                    ),
                                    const SizedBox(height: AppSpacing.small),

                                    // Neatly Formatted Subtitle Text
                                    const Text(
                                      DummyData.placeIdSubtitle,
                                      textAlign: TextAlign.center,
                                      style: AppTextStyles.inputText,
                                    ),
                                    const SizedBox(height: AppSpacing.large),

                                    // Scan Now Action Button
                                    ElevatedButton.icon(
                                      onPressed: () {},
                                      icon: const Icon(
                                        Icons.document_scanner_outlined,
                                        color: Colors.white,
                                        size: 20,
                                      ),
                                      label: const Text(
                                        DummyData.scanNowButtonText,
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 15,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: AppColors.primary,
                                        elevation: 0,
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: AppSpacing.extraLarge,
                                          vertical: AppSpacing.mediumLarge,
                                        ),
                                        shape: const RoundedRectangleBorder(
                                          borderRadius: AppRadius.smallRadius,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: AppSpacing.regular),

                          // Scanner Footer Information
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                DummyData.idRetentionNotice,
                                style: AppTextStyles.caption,
                              ),
                              GestureDetector(
                                onTap: () {},
                                child: Text(
                                  DummyData.manualEntryLink,
                                  style: AppTextStyles.link.copyWith(
                                    decoration: TextDecoration.underline,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(width: AppSpacing.extraLarge),

                  // Right Automatic Checks Column
                  Expanded(
                    flex: 35,
                    child: const AutomaticChecksCard(
                      title: DummyData.automaticChecksTitle,
                      checks: DummyData.automaticChecks,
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

  Widget _buildIdTypePill({required int index, required String label}) {
    final isSelected = _selectedIdTypeIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedIdTypeIndex = index;
        });
      },
      child: Container(
        margin: const EdgeInsets.only(right: AppSpacing.medium),
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.large,
          vertical: AppSpacing.semiMedium,
        ),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : AppColors.surface,
          borderRadius: AppRadius.extraLargeRadius,
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.border,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : AppColors.textDark,
            fontSize: 14,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildIdGraphicIllustration() {
    return Container(
      width: 180,
      height: 110,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppRadius.regularRadius,
        border: Border.all(color: const Color(0xFFE2E8F0), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(AppSpacing.mediumLarge),
      child: Row(
        children: [
          // Photo Placeholder Box
          Container(
            width: 46,
            height: 64,
            decoration: BoxDecoration(
              color: const Color(0xFFE2E8F0),
              borderRadius: AppRadius.xsRadius,
            ),
          ),
          const SizedBox(width: AppSpacing.medium),

          // Line Placeholders
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 9,
                  width: 90,
                  decoration: BoxDecoration(
                    color: const Color(0xFFCBD5E1),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                const SizedBox(height: AppSpacing.semiMedium),
                Container(
                  height: 7,
                  width: 75,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE2E8F0),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                const SizedBox(height: AppSpacing.small),
                Container(
                  height: 7,
                  width: 50,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE2E8F0),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
