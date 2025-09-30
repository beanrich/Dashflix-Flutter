import 'package:flutter/material.dart';

class DigiplusCheckBox extends StatefulWidget {
  final double boxSize; // 框尺寸, 預設 24x24
  final double symbolkSize; //
  final bool isSelected;
  final Function(bool value)? didPressed;

  const DigiplusCheckBox({
    super.key,
    this.boxSize = 24,
    this.symbolkSize = 16,
    required this.isSelected,
    this.didPressed,
  });

  @override
  DigiplusCheckBoxState createState() => DigiplusCheckBoxState();
}

class DigiplusCheckBoxState extends State<DigiplusCheckBox> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (widget.didPressed != null) {
          widget.didPressed!(!widget.isSelected);
        }
      },
      child: Container(
        width: widget.boxSize + 8,
        height: widget.boxSize + 8,
        color: Colors.transparent,
        alignment: Alignment.center,
        child: Container(
          width: widget.boxSize,
          height: widget.boxSize,
          decoration: BoxDecoration(
            color: widget.isSelected ? Color(0xFF0BE1AF) : Colors.transparent,
            borderRadius: BorderRadius.circular(2),
            border: BoxBorder.all(width: 1, color: Color(0xFF0BE1AF)),
          ),
          child: widget.isSelected
              ? Icon(Icons.check, color: Colors.black, size: widget.symbolkSize)
              : null,
        ),
      ),
    );
  }
}
