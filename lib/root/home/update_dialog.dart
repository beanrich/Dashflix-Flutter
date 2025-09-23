import 'dart:io';

import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/extension/text.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:dashflix/utils/size_32_button.dart';
import 'package:dashflix/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';

class UpdateDialog extends StatefulWidget {
  const UpdateDialog({super.key});

  @override
  UpdateDialogState createState() => UpdateDialogState();
}

class UpdateDialogState extends State<UpdateDialog> {
  bool isForceUpdate = true;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // 右上角關閉按鈕
          SizedBox(
            width: 308.0,
            height: 32,
            child: Align(
              alignment: AlignmentGeometry.centerRight,
              child: isForceUpdate
                  ? Size32Button(
                      assets: 'assets/images/utils/icon_close.png',
                      onTap: () => Get.back(),
                    )
                  : null,
            ),
          ),

          // 主內容
          SizedBox(
            width: 308.0,
            height: 347.0,
            child: Stack(
              children: [
                Positioned(
                  left: 16,
                  child: GradientText(
                    local(context).upgrade_title,
                    style: TextStyle(
                      fontWeight: w800,
                      fontSize: 28,
                      height: 1,
                      fontStyle: FontStyle.italic,
                    ),
                    gradient: LinearGradient(
                      colors: [
                        Color(0xFFA900E5),
                        Color(0xFF00DFA5),
                        Color(0xFF00DFA5),
                      ],
                      begin: AlignmentGeometry.topLeft,
                      end: AlignmentGeometry.bottomRight,
                    ),
                    textAlign: TextAlign.left,
                  ),
                ),
                Positioned(
                  right: 16,
                  child: Image.asset('assets/images/profile/icon_rocket.png'),
                ),
                Positioned(
                  top: 67,
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: Stack(
                    children: [
                      Image.asset(
                        'assets/images/profile/update_background.png',
                      ),

                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            12.heightSpace(),
                            Text(
                              'New version features:',
                              style: interStyle(w300, 13),
                            ),
                            12.heightSpace(),
                            Text("""1.Added new themes for personalization
2.Optimized app performance andspeed
3.Improved notification system
4.Fixed minor bugs for experience
5.Enhanced security protection
6.Enhanced security protection
7.Enhanced security protection
8.Optimized app performance andspeed""", style: interStyle(w300, 13)),
                            Spacer(),
                            initButtonView(),
                            16.heightSpace(),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  //
  Widget initButtonView() {
    return isForceUpdate
        ? Row(
            children: [
              initBtton(
                local(context).quit,
                style: 1,
                onTap: () => exit(1),
              ), // 關閉 App
              16.widthSpace(),
              initBtton(
                local(context).upgrade_now,
                onTap: () {
                  setState(() {
                    isForceUpdate = false;
                  });
                },
              ),
            ],
          )
        : initBtton(
            local(context).upgrade_now,
            onTap: () {
              Get.back();
            },
          );
  }

  // 初始化按鈕
  // style
  // 0: 紫色底
  // 1: 灰色底
  Widget initBtton(String title, {int style = 0, Function()? onTap}) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: 40,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: LinearGradient(
              colors: style == 0
                  ? [Color(0xFF5718CC), Color(0xFF9459FF)]
                  : [Color(0xFF7D7D7D), Color(0xFF4B4B4B)],
              begin: AlignmentGeometry.centerLeft,
              end: AlignmentGeometry.centerRight,
            ),
          ),
          alignment: Alignment.center,
          child: Text(title, style: inter500_14),
        ),
      ),
    );
  }
}
