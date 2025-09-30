import 'package:dashflix/utils/fonts.dart';
import 'package:flutter/material.dart';

// 紫色漸變按鈕
class PurpleGradientButton extends StatelessWidget {
  final String? text;
  final double? width;
  final double? height;
  final TextStyle? textStyle;
  final List<Color>? colors;
  final Widget? child;
  final Function()? onTap;

  const PurpleGradientButton({
    super.key,
    this.text,
    this.width,
    this.height,
    this.textStyle,
    this.colors,
    this.child,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(0.5 * (height ?? 0))),
          gradient: LinearGradient(
            colors: colors ?? [Color(0xFF5718CC), Color(0xFF9459FF)],
            begin: AlignmentGeometry.centerLeft,
            end: AlignmentGeometry.centerRight,
          ),
        ),
        alignment: Alignment.center,
        child: child ?? Text(text ?? '', style: textStyle ?? inter500_14),
      ),
    );
  }
}
