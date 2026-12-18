import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTextStyles {

  AppTextStyles._();
  // Main screen heading
  static const TextStyle screenTitle = TextStyle(
    color: AppColors.textDark,
    fontSize: 22,
    fontWeight: FontWeight.bold,
  );

  // Section heading
  static const TextStyle sectionTitle = TextStyle(
    color: AppColors.textDark,
    fontSize: 20,
    fontWeight: FontWeight.bold,
  );

  // Sub-section header
  static const TextStyle headerTitle = TextStyle(
    color: AppColors.textDark,
    fontSize: 18,
    fontWeight: FontWeight.bold,
  );

  // Medium card heading
  static const TextStyle cardHeading = TextStyle(
    color: AppColors.textDark,
    fontSize: 16,
    fontWeight: FontWeight.bold,
  );

  // Card heading
  static const TextStyle cardTitle = TextStyle(
    color: AppColors.textDark,
    fontSize: 14,
    fontWeight: FontWeight.bold,
  );

  // Regular body text
  static const TextStyle body = TextStyle(
    color: AppColors.textDark,
    fontSize: 13,
    fontWeight: FontWeight.w500,
  );

  // Input text
  static const TextStyle inputText = TextStyle(
    color: AppColors.textDark,
    fontSize: 14,
    fontWeight: FontWeight.w500,
  );

  // Input label
  static const TextStyle inputLabel = TextStyle(
    color: AppColors.textDark,
    fontSize: 13,
    fontWeight: FontWeight.w600,
  );

  // Subtitle
  static const TextStyle subtitle = TextStyle(
    color: AppColors.textGrey,
    fontSize: 13,
    fontWeight: FontWeight.w500,
  );

  // Small caption
  static const TextStyle caption = TextStyle(
    color: AppColors.textGrey,
    fontSize: 12,
    fontWeight: FontWeight.w500,
  );

  // Very small text
  static const TextStyle smallCaption = TextStyle(
    color: AppColors.textGrey,
    fontSize: 11,
    fontWeight: FontWeight.w500,
  );

  // Primary button text
  static const TextStyle primaryButton = TextStyle(
    color: Colors.white,
    fontSize: 14,
    fontWeight: FontWeight.bold,
  );

  // Secondary button text
  static const TextStyle secondaryButton = TextStyle(
    color: AppColors.textDark,
    fontSize: 14,
    fontWeight: FontWeight.bold,
  );

  // Link text
  static const TextStyle link = TextStyle(
    color: AppColors.primary,
    fontSize: 13,
    fontWeight: FontWeight.bold,
  );
}
