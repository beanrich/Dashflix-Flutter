import 'package:dashflix/utils/extension/text.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:flutter/material.dart';

class DigiplusGradientText extends StatelessWidget {
  final String title;
  final TextStyle? style;
  final TextAlign? textAlign;

  const DigiplusGradientText(
    this.title, {
    super.key,
    this.style,
    this.textAlign,
  });

  @override
  Widget build(BuildContext context) {
    return GradientText(
      title,
      style: style ?? interStyle(w900, 24),
      gradient: LinearGradient(
        colors: [Color(0xFFA900E5), Color(0xFF00DFA5), Color(0xFF60EFFF)],
        begin: AlignmentGeometry.topLeft,
        end: AlignmentGeometry.bottomRight,
      ),
      textAlign: textAlign ?? TextAlign.left,
    );
  }
}
