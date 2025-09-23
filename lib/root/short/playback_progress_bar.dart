import 'dart:math';

import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:flutter/material.dart';

class PlaybackProgressBar extends StatefulWidget {
  int currentSeconds;
  int totalSeconds;
  bool isEnabled;
  Function()? didStartDrag; // 已開始拖動進度條
  Function(int seconds)? didFinishedDrag; // 已結束拖動進度條

  PlaybackProgressBar({
    super.key,
    this.currentSeconds = 0,
    this.totalSeconds = 0,
    this.isEnabled = true,
    this.didStartDrag,
    this.didFinishedDrag,
  });

  @override
  PlaybackProgressBarState createState() => PlaybackProgressBarState();
}

class PlaybackProgressBarState extends State<PlaybackProgressBar> {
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

  @override
  void initState() {
    super.initState();

    //
    ballOffset = minOffset();
  }

  @override
  Widget build(BuildContext context) {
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
              Text(toTimeString(widget.currentSeconds), style: inter300_12),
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
                              width: 100,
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
                                          0.5 * (cursorTouchSize - cursorSize)
                                    : ballOffset,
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
              Text(toTimeString(widget.totalSeconds), style: inter300_12),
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
    ballOffset =
        ballOffset +
        (details != null ? details.localPosition.dx : moveOffset) -
        0.5 * (cursorTouchSize - cursorSize);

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
    var totalText = toTimeString(widget.totalSeconds);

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
    var seconds = offsetRate * widget.totalSeconds;
    var secondsRegulate = min(max(0, seconds), widget.totalSeconds.toDouble());

    return secondsRegulate.round();
  }

  // 將秒數轉成 時(如果有):分:秒 格式
  String toTimeString(int value) {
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
