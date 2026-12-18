import 'package:flutter/material.dart';

class AppSpacing {
  AppSpacing._();
  // Basic spacing values
  static const double xxs = 6.0;
  static const double xs = 4.0;
  static const double small = 8.0;
  static const double semiMedium = 10.0;
  static const double medium = 12.0;
  static const double mediumLarge = 14.0;
  static const double regular = 16.0;
  static const double large = 20.0;
  static const double extraLarge = 24.0;
  static const double section = 28.0;
  static const double screen = 32.0;

  // Common horizontal and vertical padding
  static const EdgeInsets paddingSmall =
  EdgeInsets.all(small);

  static const EdgeInsets paddingRegular =
  EdgeInsets.all(regular);

  static const EdgeInsets paddingLarge =
  EdgeInsets.all(large);

  static const EdgeInsets paddingCard =
  EdgeInsets.all(22.0);

  static const EdgeInsets paddingScreen =
  EdgeInsets.all(extraLarge);

  // Symmetric padding
  static const EdgeInsets horizontalSmall =
  EdgeInsets.symmetric(horizontal: small);

  static const EdgeInsets horizontalRegular =
  EdgeInsets.symmetric(horizontal: regular);

  static const EdgeInsets horizontalLarge =
  EdgeInsets.symmetric(horizontal: large);

  static const EdgeInsets horizontalScreen =
  EdgeInsets.symmetric(horizontal: extraLarge);

  static const EdgeInsets verticalSmall =
  EdgeInsets.symmetric(vertical: small);

  static const EdgeInsets verticalRegular =
  EdgeInsets.symmetric(vertical: regular);

  static const EdgeInsets verticalLarge =
  EdgeInsets.symmetric(vertical: large);

  // Common form field padding
  static const EdgeInsets inputPadding =
  EdgeInsets.symmetric(
    horizontal: regular,
    vertical: 14.0,
  );
}
