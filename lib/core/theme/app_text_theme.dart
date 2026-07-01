import 'package:flutter/material.dart';

class AppTextTheme {
  static const String fontFamily = 'DM Sans';

  static TextTheme get textTheme {
    return const TextTheme(
      displayLarge: TextStyle(
        fontFamily: fontFamily,
        fontSize: 30,
        height: 38 / 30,
        letterSpacing: -0.5,
        fontWeight: FontWeight.w700,
      ),
      displayMedium: TextStyle(
        fontFamily: fontFamily,
        fontSize: 24,
        height: 32 / 24,
        fontWeight: FontWeight.w700,
      ),
      displaySmall: TextStyle(
        fontFamily: fontFamily,
        fontSize: 20,
        height: 28 / 20,
        fontWeight: FontWeight.w600,
      ),
      bodyLarge: TextStyle(
        fontFamily: fontFamily,
        fontSize: 18,
        height: 26 / 18,
        fontWeight: FontWeight.w400,
      ),
      bodyMedium: TextStyle(
        fontFamily: fontFamily,
        fontSize: 16,
        height: 24 / 16,
        fontWeight: FontWeight.w400,
      ),
      labelLarge: TextStyle(
        fontFamily: fontFamily,
        fontSize: 16,
        height: 20 / 16,
        letterSpacing: 0.5,
        fontWeight: FontWeight.w600,
      ),
      labelMedium: TextStyle(
        fontFamily: fontFamily,
        fontSize: 14,
        height: 18 / 14,
        letterSpacing: 1,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}
