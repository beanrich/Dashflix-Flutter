import 'package:cached_network_image/cached_network_image.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:flutter/material.dart';

// 劇集封面圖
class DramaCover extends StatelessWidget {
  bool isHot;
  bool isNew;

  DramaCover({super.key, this.isHot = false, this.isNew = false});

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
              child: CachedNetworkImage(
                imageUrl:
                    'https://lumiere-a.akamaihd.net/v1/images/hoppers-teaserposter-ph_33738603.jpeg',
                fit: BoxFit.cover,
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
                Text('210.9k', style: inter500_10),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
