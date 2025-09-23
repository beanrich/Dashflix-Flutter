import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/size_32_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DigiPlusNavigationBar extends StatelessWidget {
  final String title;
  final bool showBack;
  final bool? showRightClose;
  final TextAlign titleTextAlign;
  final Widget? rightWidget;
  final bool isEnabled;

  const DigiPlusNavigationBar(
    this.title, {
    super.key,
    this.showBack = false,
    this.showRightClose = false,
    this.titleTextAlign = TextAlign.left,
    this.rightWidget,
    this.isEnabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48,
      margin: EdgeInsets.only(top: MediaQuery.of(context).padding.top),
      child: Stack(
        children: [
          // 標題在中間
          if (titleTextAlign == TextAlign.center)
            Center(
              child: Text(
                title,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),

          // 標題靠左
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                children: [
                  // 左側: 返回按鈕
                  if (showBack == true) initBackButton(),

                  // 中間: 標題
                  titleTextAlign == TextAlign.center
                      ? Container(
                          width: 48,
                          height: 48,
                          color: Colors.transparent,
                        )
                      : Text(
                          title,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.w900,
                          ),
                        ),

                  // 撐高度
                  48.heightSpace(),
                ],
              ),

              // 右側: 關閉按鈕
              if (showRightClose == true)
                Size32Button(
                  assets: 'assets/images/utils/icon_close.png',
                  onTap: () => Get.back(),
                ),

              // 右側: 自定義組件
              if (rightWidget != null) Container(child: rightWidget),
            ],
          ),
        ],
      ),
    );
  }

  // 左上: 返回按鈕
  Widget initBackButton() {
    return Row(
      children: [
        Size32Button(
          assets: 'assets/images/utils/icon_left_arrow_24.png',
          onTap: () {
            if (isEnabled) {
              Get.back();
            }
          },
        ),
        16.widthSpace(),
      ],
    );
  }
}
