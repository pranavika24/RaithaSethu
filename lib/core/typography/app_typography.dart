import 'package:flutter/material.dart';

/// Typography settings for Raitha Sethu, using Inter as the default font.
class AppTypography {
  static const String fontFamily = 'Inter';

  static final TextTheme textTheme = TextTheme(
    displayLarge: TextStyle(fontFamily: fontFamily, fontSize: 40, fontWeight: FontWeight.w700),
    displayMedium: TextStyle(fontFamily: fontFamily, fontSize: 32, fontWeight: FontWeight.w700),
    headlineMedium: TextStyle(fontFamily: fontFamily, fontSize: 24, fontWeight: FontWeight.w600),
    titleLarge: TextStyle(fontFamily: fontFamily, fontSize: 20, fontWeight: FontWeight.w600),
    bodyLarge: TextStyle(fontFamily: fontFamily, fontSize: 16, fontWeight: FontWeight.w400),
    bodyMedium: TextStyle(fontFamily: fontFamily, fontSize: 14, fontWeight: FontWeight.w400),
    labelLarge: TextStyle(fontFamily: fontFamily, fontSize: 12, fontWeight: FontWeight.w600),
  );
}
