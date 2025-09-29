import 'package:dashflix/utils/fonts.dart';
import 'package:flutter/material.dart';

// style 風格
// 0: Bonus
// 1: 點數
class RewardHorizontalCell extends StatelessWidget {
  final int style;
  final String title;
  final String description;
  final bool isEnabled;
  final String purpleImageAssets;
  final Function()? onTap;

  const RewardHorizontalCell({
    super.key,
    required this.title,
    required this.description,
    required this.style,
    this.isEnabled = true,
    this.purpleImageAssets =
        'assets/images/utils/icon_arrow2_forward_24.png', // 預設為白色向右箭頭
    this.onTap,
  });

  const RewardHorizontalCell.bouns({
    super.key,
    required this.title,
    required this.description,
    this.style = 0,
    this.isEnabled = true,
    this.purpleImageAssets = 'assets/images/utils/icon_arrow2_forward_24.png',
    this.onTap,
  });

  const RewardHorizontalCell.point({
    super.key,
    required this.title,
    required this.description,
    this.style = 1,
    this.isEnabled = true,
    this.purpleImageAssets = 'assets/images/utils/icon_arrow2_forward_24.png',
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (isEnabled && onTap != null) {
          onTap!();
        }
      },
      child: Opacity(
        opacity: isEnabled ? 1.0 : 0.5,
        child: Container(
          decoration: BoxDecoration(
            color: Color(0xFF2C2631),
            borderRadius: BorderRadius.circular(14),
          ),
          clipBehavior: Clip.hardEdge,
          child: Stack(
            children: [
              Container(
                padding: EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: EdgeInsets.only(left: 30),
                          child: Text(title, style: inter500_18),
                        ),
                        Text(description, style: inter400_12),
                      ],
                    ),
                    GestureDetector(
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: Color(0xFF852EFF),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Image.asset(
                          purpleImageAssets,
                          // isEnabled
                          //     ? 'assets/images/utils/icon_arrow2_forward_24.png'
                          //     : 'assets/images/utils/icon_check_24.png',
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              //
              Positioned(
                left: 6,
                top: 6,
                child: Image.asset(
                  style == 0
                      ? 'assets/images/reward/icon_bonus_36.png'
                      : 'assets/images/reward/icon_token_36.png',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
