import 'package:dashflix/utils/digiplus_widgets/digiplus_network_image.dart';
import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:flutter/material.dart';

// 劇集封面圖
class MediaCover extends StatelessWidget {
  final String imageUrl;
  final String tagText;
  final int tagBackgroundIndex;
  final int playCount;
  final BoxFit fit;

  const MediaCover({
    super.key,
    required this.tagBackgroundIndex,
    required this.imageUrl,
    required this.tagText,
    required this.playCount,
    this.fit = BoxFit.cover,
  });

  @override
  Widget build(BuildContext context) {
    Color labelBackgroundColor = getLabelBackgroundColor(tagBackgroundIndex);

    return Stack(
      children: [
        // 封面圖
        Positioned.fill(
          child: AspectRatio(
            aspectRatio: 143.0 / 108.0,
            child: Container(
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(4)),
              clipBehavior: Clip.hardEdge,
              child: DigiplusNetworkImage(
                imageUrl,
                fit: fit,
                placeholder:
                    'assets/images/utils/placeholder_vertical_small.png',
              ),
            ),
          ),
        ),

        // 左上角標
        if (tagText.isNotEmpty)
          Positioned(
            left: 4,
            top: 4,
            child: Container(
              padding: EdgeInsets.only(left: 4, right: 4, top: 1, bottom: 2),
              decoration: BoxDecoration(
                color: labelBackgroundColor,
                borderRadius: BorderRadius.circular(2),
              ),
              child: Text(
                tagText,
                style: TextStyle(
                  fontFamily: 'DIN',
                  fontWeight: w900,
                  fontSize: 10,
                  color: Colors.white,
                ),
              ),
            ),
          ),

        // 右下角標
        Positioned(
          right: 4,
          bottom: 4,
          child: Container(
            padding: EdgeInsets.only(right: 4, bottom: 2),
            decoration: BoxDecoration(
              color: Colors.black.withAlpha(77),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Icon(Icons.arrow_right_rounded, color: Colors.white, size: 18),
                Text(playCount.formatReadability(), style: inter500_10),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // 獲取: 標籤背景色, 預設灰色
  Color getLabelBackgroundColor(int index) {
    switch (index) {
      case 1:
        return Color(0xFF888888);
      case 2:
        return Color(0xFFFF3D00);
      case 3:
        return Color(0xFFCD7100);
      case 4:
        return Color(0xFF4781FF);
      case 5:
        return Color(0xFF9A6BFF);
      case 6:
        return Color(0xFFE325F8);
      case 7:
        return Color(0xFF009982);
      default:
        return Color(0xFF888888);
    }
  }
}
