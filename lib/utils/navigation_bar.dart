import 'package:dashflix/utils/extension/int.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DigiPlusNavigationBar extends StatelessWidget {
  String title;
  bool? showBack = false;
  bool? showRightClose = false;

  DigiPlusNavigationBar(
    this.title, {
    super.key,
    this.showBack,
    this.showRightClose,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48,
      margin: EdgeInsets.only(top: MediaQuery.of(context).padding.top),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              // 左上: 返回按鈕
              if (showBack == true) initBackButton(),

              // 中間: 標題
              Text(
                title,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),

          // 右上: 關閉按鈕
          if (showRightClose == true) initCloseButton(),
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
