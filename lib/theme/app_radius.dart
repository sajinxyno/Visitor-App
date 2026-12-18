import 'package:flutter/material.dart';

class AppRadius {

  AppRadius._();
  // Radius values
  static const double xs = 6.0;
  static const double small = 8.0;
  static const double medium = 10.0;
  static const double regular = 12.0;
  static const double semiLarge = 14.0;
  static const double large = 16.0;
  static const double extraLarge = 20.0;
  static const double circular = 50.0;

  // Reusable BorderRadius values
  static const BorderRadius xsRadius =
  BorderRadius.all(Radius.circular(xs));

  static const BorderRadius smallRadius =
  BorderRadius.all(Radius.circular(small));

  static const BorderRadius mediumRadius =
  BorderRadius.all(Radius.circular(medium));

  static const BorderRadius regularRadius =
  BorderRadius.all(Radius.circular(regular));

  static const BorderRadius semiLargeRadius =
  BorderRadius.all(Radius.circular(semiLarge));

  static const BorderRadius largeRadius =
  BorderRadius.all(Radius.circular(large));

  static const BorderRadius extraLargeRadius =
  BorderRadius.all(Radius.circular(extraLarge));

  static const BorderRadius circularRadius =
  BorderRadius.all(Radius.circular(circular));
}
