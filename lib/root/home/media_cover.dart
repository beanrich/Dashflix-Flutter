import 'package:dashflix/models/media_model.dart';
import 'package:dashflix/utils/digiplus_widgets/digiplus_network_image.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:dashflix/utils/widgets/alert_text.dart';
import 'package:flutter/material.dart';

// 劇集封面圖
class MediaCover extends StatelessWidget {
  final MediaModel item;
  final bool isHot;
  final bool isNew;
  final BoxFit fit;

  const MediaCover(
    this.item, {
    super.key,
    this.isHot = false,
    this.isNew = false,
    this.fit = BoxFit.cover,
  });

  @override
  Widget build(BuildContext context) {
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
                item.cover_img.isNotEmpty
                    ? item.cover_img
                    : 'https://lumiere-a.akamaihd.net/v1/images/hoppers-teaserposter-ph_33738603.jpeg',
                fit: fit,
              ),
            ),
          ),
        ),

        // 左上角標
        if (isHot || isNew)
          Positioned(
            left: 4,
            top: 4,
            child: Image.asset(
              isHot
                  ? 'assets/images/home/icon_hot.png'
                  : 'assets/images/home/icon_new.png',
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
                AlertText('观影次数', style: inter500_10),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
