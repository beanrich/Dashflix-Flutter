import 'package:dashflix/utils/colors.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:flutter/material.dart';

// 彩色邊框按鈕
class ColorBorderButton extends StatefulWidget {
  final String title;
  final TextStyle? titleTextStyle; // 標題文字風格, 預設 inter700_16
  final bool isEnabled;
  final Function()? onTap;

  const ColorBorderButton(
    this.title, {
    super.key,
    this.isEnabled = true,
    this.onTap,
    this.titleTextStyle,
  });

  @override
  ColorBorderButtonState createState() => ColorBorderButtonState();
}

class ColorBorderButtonState extends State<ColorBorderButton> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (widget.isEnabled && widget.onTap != null) {
          widget.onTap!();
        }
      },
      child: Opacity(
        opacity: widget.isEnabled ? 1.0 : 0.5,
        child: Container(
          width: double.infinity,
          height: 44,
          padding: EdgeInsets.all(1),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFFA800FF), Color(0xFF4464C4), Color(0xFF0BE1AF)],
            ),
            borderRadius: BorderRadius.all(Radius.circular(8)),
          ),
          child: Container(
            decoration: BoxDecoration(
              color: COLOR_PRIMARY,
              borderRadius: BorderRadius.all(Radius.circular(8)),
            ),
            alignment: Alignment.center,
            child: Text(
              widget.title,
              style: widget.titleTextStyle ?? inter700_16,
            ),
          ),
        ),
      ),
    );
  }
}
