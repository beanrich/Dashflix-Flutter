import 'package:dashflix/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

extension DigiplusInt on int {
  // 將數字格式化輸出加上千位符號
  // 輸入: 1000
  // 輸出: 1,000
  String formatThousandsPlaceholder() {
    return NumberFormat("#,##0", "en_US").format(this);
  }

  // 格式化時間戳
  String formatWatchTime(BuildContext context) {
    // 計算秒差
    int now = (DateTime.now().millisecondsSinceEpoch / 1000.0).toInt();
    int difference = now - this;

    // 小於一分鐘
    if (difference < 60) return local(context).just;

    //
    int minutes = (difference / 60).toInt();
    int hours = (minutes / 60).toInt();
    int days = (hours / 24).toInt();

    return days > 0
        ? local(context).days_ago(days)
        : hours > 0
        ? local(context).hours_ago(hours)
        : local(context).minutes_ago(minutes);
  }

  // 格式化: 以 K、M 的符號展示數字
  String formatReadability() {
    if (this >= 1000000) {
      return '${(this / 1000000.0 * 10).toInt() / 10}M';
    } else if (this >= 1000) {
      return '${(this / 1000.0 * 10).toInt() / 10}K';
    } else {
      return toString();
    }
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
