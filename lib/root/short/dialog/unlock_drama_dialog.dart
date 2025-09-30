import 'package:dashflix/root/profile/background_top_image.dart';
import 'package:dashflix/utils/colors.dart';
import 'package:dashflix/utils/digiplus_widgets/digiplus_checkbox.dart';
import 'package:dashflix/utils/extension/double.dart';
import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:dashflix/utils/widgets/size_32_button.dart';
import 'package:dashflix/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';

class UnlockDramaDialog extends StatefulWidget {
  int index;

  UnlockDramaDialog({super.key, required this.index});

  @override
  UnlockDramaDialogState createState() => UnlockDramaDialogState();
}

class UnlockDramaDialogState extends State<UnlockDramaDialog> {
  bool isAutoUnlockNextEpisode = false; // true: 自動解鎖下一集

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // 左上: 星星 Bouns
        Image.asset('assets/images/short/icon_bonus_start_143.png'),

        //
        Positioned(
          // top: 87,
          // left: 0,
          // right: 0,
          // bottom: 0,
          child: Container(
            margin: EdgeInsets.only(top: 87),
            color: COLOR_PRIMARY,
            child: Stack(
              children: [
                BackgroundTopImage(),

                Container(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          22.heightSpace(),
                          Text(
                            local(context).unlock_episode,
                            style: inter500_18,
                          ),
                          25.heightSpace(),
                          Row(
                            children: [
                              Text(
                                local(
                                  context,
                                ).episode_n_unlock_price(widget.index),
                                style: inter400_16_50,
                              ),
                              7.widthSpace(),
                              Text(
                                '3 ${local(context).bonus}',
                                style: inter400_16,
                              ),
                            ],
                          ),
                          30.heightSpace(),
                          Text(
                            '${local(context).your_bonus}:',
                            style: inter400_12,
                          ),
                          12.heightSpace(),
                          Row(
                            children: [
                              Image.asset(
                                'assets/images/short/icon_bouns_48.png',
                              ),
                              Text(
                                1000.formatThousandsPlaceholder(),
                                style: inter700_36,
                              ),
                            ],
                          ),
                        ],
                      ),
                      44.heightSpace(),
                      Text(
                        local(context).unlock_episode_tip1,
                        style: inter300_10_50,
                      ),
                      13.heightSpace(),
                      initUnlockButton(), // 解鎖按鈕
                      14.heightSpace(),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            isAutoUnlockNextEpisode = !isAutoUnlockNextEpisode;
                          });
                        },
                        child: Container(
                          color: Colors.transparent,
                          height: 32,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              DigiplusCheckBox(
                                boxSize: 16,
                                symbolkSize: 14,
                                isSelected: isAutoUnlockNextEpisode,
                                didPressed: (value) {
                                  setState(() {
                                    isAutoUnlockNextEpisode = value;
                                  });
                                },
                              ),
                              8.widthSpace(),
                              Text(
                                local(context).unlock_episode_tip2,
                                style: inter400_10,
                              ),
                            ],
                          ),
                        ),
                      ),
                      20.heightSpace(),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 36),
                        child: Row(
                          children: [
                            Expanded(
                              child: Container(
                                height: 1,
                                color: Colors.white.withAlpha(30),
                              ),
                            ),
                            12.widthSpace(),
                            Text(local(context).or, style: inter500_12),
                            12.widthSpace(),
                            Expanded(
                              child: Container(
                                height: 1,
                                color: Colors.white.withAlpha(30),
                              ),
                            ),
                          ],
                        ),
                      ),
                      16.heightSpace(),

                      // 按鈕: 觀看廣告解鎖
                      initWatchAdButton(),

                      //
                      (28 + MediaQuery.of(context).padding.bottom)
                          .heightSpace(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),

        // 右上: 關閉按鈕
        Positioned(
          top: 42,
          right: 13,
          child: Size32Button(
            assets: 'assets/images/utils/icon_close_circle_26.png',
            onTap: () => Get.back(),
          ),
        ),
      ],
    );
  }

  // 解鎖按鈕
  Widget initUnlockButton() {
    return GestureDetector(
      onTap: () {
        print(444);
      },
      child: Container(
        height: 40,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            colors: [Color(0xFF5718CC), Color(0xFF9459FF)],
            begin: AlignmentGeometry.centerLeft,
            end: AlignmentGeometry.centerRight,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/images/utils/icon_unlock_24.png'),
            8.widthSpace(),
            Text(local(context).unlock_now, style: inter500_14),
          ],
        ),
      ),
    );
  }

  // 按鈕: 觀看廣告解鎖
  Widget initWatchAdButton() {
    return GestureDetector(
      onTap: () {
        print(56789);
      },
      child: Container(
        height: 40,
        padding: EdgeInsets.all(1),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF9911E0), Color(0xFF4464C4), Color(0xFF0BE1AF)],
            begin: AlignmentGeometry.topLeft,
            end: AlignmentGeometry.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20),
        ),
        clipBehavior: Clip.hardEdge,
        child: Container(
          decoration: BoxDecoration(
            color: Color(0xFF1C1D21),
            borderRadius: BorderRadius.circular(19),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset('assets/images/short/icon_videocam_24.png'),
              8.widthSpace(),
              Text(
                local(context).unlock_episode_tip3(1, 3),
                style: inter500_12,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
