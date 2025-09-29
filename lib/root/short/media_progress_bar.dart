import 'dart:math';

import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

// 視頻播放進度條，包含展示當前時間和視頻時長
class MediaProgressBar extends StatefulWidget {
  final VideoPlayerController? videoPlayerController;
  final bool isEnabled; // 是否允許操作進度條
  final Function()? didStartDrag; // 已開始拖動進度條
  final Function(int seconds)? didFinishedDrag; // 已結束拖動進度條

  const MediaProgressBar(
    this.videoPlayerController, {
    super.key,
    this.isEnabled = true,
    this.didStartDrag,
    this.didFinishedDrag,
  });

  @override
  MediaProgressBarState createState() => MediaProgressBarState();
}

class MediaProgressBarState extends State<MediaProgressBar> {
  double ballOffset = 0; // 初始偏移量

  //
  double cursorTouchSize = 32; // 光標觸碰區域直徑
  double cursorSize = 14; // 光標直徑

  //
  double minOffset() => -0.5 * (cursorTouchSize - cursorSize);

  // 當光標移動到最右側時的回撤距離
  double retreatOffset() => 0.5 * (cursorTouchSize - cursorSize) + cursorSize;

  //
  bool isMoving = false;
  double moveOffset = 0;
  double barMaxWidth = 0; // 進度條最大寬度

  // 視頻播放器
  VideoPlayerController? videoController() => widget.videoPlayerController;

  // 視頻當前秒數
  int currentSeconds() => videoController()?.value.position.inSeconds ?? 0;

  // 視頻總秒數
  int totalSeconds() => videoController()?.value.duration.inSeconds ?? 0;

  // 獲取: 進度條寬度
  double progressBarWidth() {
    var current = currentSeconds().toDouble();
    var total = totalSeconds().toDouble();

    var s = current == 0 || total == 0 ? 0 : (current / total) * barMaxWidth;

    return max(0, s - 0.5 * (cursorTouchSize - cursorSize));
  }

  @override
  Widget build(BuildContext context) {
    ballOffset = progressBarWidth();

    return Column(
      children: [
        16.heightSpace(),
        SizedBox(
          height: 18,
          child: isMoving
              ? Center(child: Text(getMoveTimeString(), style: inter500_14))
              : null,
        ),
        16.heightSpace(),

        //
        SizedBox(
          height: 32,
          child: Row(
            children: [
              // 當前進度
              Text(toTimeString(currentSeconds()), style: inter300_12),
              10.widthSpace(),

              // 進度條
              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    // 更新最大寬度
                    if (barMaxWidth == 0 ||
                        barMaxWidth != constraints.maxWidth) {
                      barMaxWidth = constraints.maxWidth;
                    }

                    return SizedBox(
                      height: 32,
                      child: Stack(
                        children: [
                          // 進度條的底
                          Positioned.fill(
                            child: Center(
                              child: Container(
                                height: 2,
                                decoration: BoxDecoration(
                                  color: Colors.white.withAlpha(128),
                                  borderRadius: BorderRadius.circular(1),
                                ),
                              ),
                            ),
                          ),

                          // 當前播放進度
                          Positioned(
                            left: 0,
                            top: 15,
                            child: Container(
                              width: progressBarWidth(),
                              height: 2,
                              decoration: BoxDecoration(
                                color: Color(0xFF0BE1AF),
                                borderRadius: BorderRadius.circular(1),
                              ),
                            ),
                          ),

                          // 小圓球
                          Positioned(
                            left: min(
                              barMaxWidth - retreatOffset(),
                              max(
                                -0.5 * (cursorTouchSize - cursorSize),
                                isMoving
                                    ? ballOffset +
                                          moveOffset -
                                          0.5 * (cursorTouchSize + cursorSize)
                                    : progressBarWidth() -
                                          0.5 * cursorTouchSize,
                              ),
                            ),
                            child: GestureDetector(
                              onHorizontalDragUpdate: (details) {
                                if (!widget.isEnabled) return;
                                didStartDrag(details);
                              },
                              onHorizontalDragCancel: () {
                                if (!widget.isEnabled) return;
                                didFinishedDrag();
                              },
                              onHorizontalDragEnd: (details) {
                                if (!widget.isEnabled) return;
                                didFinishedDrag(details: details);
                              },
                              child: Container(
                                width: cursorTouchSize,
                                height: cursorTouchSize,
                                color: Colors.transparent,
                                alignment: Alignment.center,
                                child: Container(
                                  width: cursorSize,
                                  height: cursorSize,
                                  decoration: BoxDecoration(
                                    color: Color(0xFF0BE1AF),
                                    borderRadius: BorderRadius.circular(7),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),

              // 總片長
              10.widthSpace(),
              Text(toTimeString(totalSeconds()), style: inter300_12),
            ],
          ),
        ),
      ],
    );
  }

  // 已開始拖動進度條
  void didStartDrag(DragUpdateDetails details) {
    moveOffset = details.localPosition.dx;

    setState(() {
      isMoving = true;
    });

    // 回調: 通知外部已開始拖動
    if (widget.didStartDrag != null) {
      widget.didStartDrag!();
    }
  }

  // 拖動結束或取消
  void didFinishedDrag({DragEndDetails? details}) {
    // 更新最後位置
    moveOffset = details != null ? details.localPosition.dx : 0;

    //
    setState(() {
      isMoving = false;
    });

    // 回調: 通知外部拖動後的秒數
    if (widget.didFinishedDrag != null) {
      widget.didFinishedDrag!(getMoveSeconds());
    }
  }

  // 獲取: 拖動時的時間字符串
  String getMoveTimeString() {
    var currectText = toTimeString(getMoveSeconds());
    var totalText = toTimeString(totalSeconds());

    return '$currectText/$totalText';
  }

  // 獲取: 拖動情境下的秒數
  int getMoveSeconds() {
    // offset:          當前偏移量
    // offsetRate:      偏移量佔比
    // seconds:         換算後的秒數
    // secondsRegulate: 校正後的秒數
    var offset = ballOffset + moveOffset + 0.5 * (cursorTouchSize - cursorSize);
    var offsetRate = offset / barMaxWidth;
    var seconds = offsetRate * totalSeconds();
    var secondsRegulate = min(max(0, seconds), totalSeconds().toDouble());

    return secondsRegulate.round();
  }

  // 將秒數轉成 時(如果有):分:秒 格式
  String toTimeString(int? totalSeconds) {
    int value = totalSeconds ?? 0;
    var time = Duration(seconds: value);

    Duration minutes = Duration(seconds: value - time.inHours * 60 * 60);
    Duration seconds = Duration(
      seconds: value - time.inHours * 60 * 60 - minutes.inMinutes * 60,
    );

    var hoursText = time.inHours.toString().padLeft(2, '0');
    var minutesText = minutes.inMinutes.toString().padLeft(2, '0');
    var secondsText = seconds.inSeconds.toString().padLeft(2, '0');

    return time.inHours > 0
        ? '$hoursText:$minutesText:$secondsText'
        : '$minutesText:$secondsText';
  }
}
