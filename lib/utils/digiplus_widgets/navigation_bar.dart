import 'package:dashflix/utils/extension/int.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DigiPlusNavigationBar extends StatelessWidget {
  String title;
  bool? showBack = false;
  bool? showRightClose = false;
  TextAlign titleTextAlign = TextAlign.left;
  Widget? rightWidget;

  DigiPlusNavigationBar(
    this.title, {
    super.key,
    this.showBack,
    this.showRightClose,
    this.titleTextAlign = TextAlign.left,
    this.rightWidget,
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
              if (showRightClose == true) initCloseButton(),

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
        GestureDetector(
          onTap: () => Get.back(),
          child: Icon(Icons.arrow_back, color: Colors.white, size: 24),
        ),
        16.widthSpace(),
      ],
    );
  }

  // 右上: 關閉按鈕
  Widget initCloseButton() {
    return GestureDetector(
      onTap: () => Get.back(),
      child: SizedBox(
        width: 32,
        height: 32,
        child: Image.asset(
          'assets/images/utils/icon_close.png',
          width: 24,
          height: 24,
        ),
      ),
    );
  }
}
