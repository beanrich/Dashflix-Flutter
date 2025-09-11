import 'package:flutter/material.dart';

// 字寬由粗到細、大到小
TextStyle inter900_20 = interStyle(w900, 20);
TextStyle inter700_36 = interStyle(w700, 36);
TextStyle inter700_18 = interStyle(w700, 18);
TextStyle inter700_16 = interStyle(w700, 16);
TextStyle inter500_16 = interStyle(w500, 16);
TextStyle inter500_14 = interStyle(w500, 14);
TextStyle inter500_12 = interStyle(w500, 12);
TextStyle inter400_12 = interStyle(w400, 12);
TextStyle inter400_10 = interStyle(w400, 10);
TextStyle inter400_10_50 = interStyle(w400, 10, alpha: 128);

//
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
}) {
  return TextStyle(
    fontFamily: 'Inter',
    fontWeight: fontWeight,
    fontSize: fontSize,
    color: color.withAlpha(alpha),
  );
}
