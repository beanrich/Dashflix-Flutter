import 'package:flutter/material.dart';

// 字寬由粗到細、大到小、透明度高到低
TextStyle inter900_24 = interStyle(w900, 24);
TextStyle inter900_18 = interStyle(w900, 18);
TextStyle inter900_20 = interStyle(w900, 20);
TextStyle inter700_36 = interStyle(w700, 36);
TextStyle inter700_32 = interStyle(w700, 32);
TextStyle inter700_20 = interStyle(w700, 20);
TextStyle inter700_18 = interStyle(w700, 18);
TextStyle inter700_16 = interStyle(w700, 16);
TextStyle inter700_14 = interStyle(w700, 14);
TextStyle inter700_12 = interStyle(w700, 12);
TextStyle inter600_18 = interStyle(w600, 18);
TextStyle inter600_16 = interStyle(w600, 16);
TextStyle inter600_12 = interStyle(w600, 12);
TextStyle inter500_20 = interStyle(w500, 20);
TextStyle inter500_18 = interStyle(w500, 18);
TextStyle inter500_16 = interStyle(w500, 16);
TextStyle inter500_14 = interStyle(w500, 14);
TextStyle inter500_14_50 = interStyle(w500, 14, alpha: 128);
TextStyle inter500_12 = interStyle(w500, 12);
TextStyle inter500_10 = interStyle(w500, 10);
TextStyle inter400_18 = interStyle(w400, 18);
TextStyle inter400_16 = interStyle(w400, 16);
TextStyle inter400_16_50 = interStyle(w400, 16, alpha: 128);
TextStyle inter400_14 = interStyle(w400, 14);
TextStyle inter400_14_50 = interStyle(w400, 14, alpha: 128);
TextStyle inter400_12 = interStyle(w400, 12);
TextStyle inter400_12_50 = interStyle(w400, 12, alpha: 128);
TextStyle inter400_10 = interStyle(w400, 10);
TextStyle inter400_10_50 = interStyle(w400, 10, alpha: 128);
TextStyle inter300_12 = interStyle(w300, 12);
TextStyle inter300_10 = interStyle(w300, 10);
TextStyle inter300_10_50 = interStyle(w300, 10, alpha: 128);
TextStyle interAlert = interStyle(w400, 12, color: Colors.red);

//
FontWeight w300 = FontWeight.w300;
FontWeight w400 = FontWeight.w400;
FontWeight w500 = FontWeight.w500;
FontWeight w600 = FontWeight.w600;
FontWeight w700 = FontWeight.w700;
FontWeight w800 = FontWeight.w800;
FontWeight w900 = FontWeight.w900;

//
TextStyle interStyle(
  FontWeight fontWeight,
  double fontSize, {
  Color color = Colors.white,
  int alpha = 255,
  double? height,
}) {
  return TextStyle(
    fontFamily: 'Inter',
    fontWeight: fontWeight,
    fontSize: fontSize,
    color: color.withAlpha(alpha),
    height: height,
  );
}
