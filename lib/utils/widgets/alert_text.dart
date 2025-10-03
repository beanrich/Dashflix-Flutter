import 'package:flutter/material.dart';

class AlertText extends StatelessWidget {
  final String text;
  final TextStyle? style;
  final int? maxLines;
  final TextAlign? textAlign;

  const AlertText(
    this.text, {
    super.key,
    this.style,
    this.maxLines,
    this.textAlign,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontWeight: style?.fontWeight,
        fontSize: style?.fontSize,
        color: Color(0xFFFF2D21),
      ),
      maxLines: maxLines,
      textAlign: textAlign,
    );
  }
}
