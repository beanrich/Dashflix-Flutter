import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

extension DigiplusInt on double {
  String formatThousandsPlaceholder() {
    return NumberFormat("#,##0", "en_US").format(this);
  }

  //
  Widget widthSpace({double height = 1, Color color = Colors.transparent}) {
    return Container(width: toDouble(), height: height, color: color);
  }

  //
  Widget heightSpace({double width = 1, Color color = Colors.transparent}) {
    return Container(width: width, height: toDouble(), color: color);
  }
}
