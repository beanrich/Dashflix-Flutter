import 'dart:io';

import 'package:dashflix/models/api_update_model.dart';
import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:dashflix/utils/widgets/gradient_text.dart';
import 'package:dashflix/utils/widgets/size_32_button.dart';
import 'package:dashflix/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/route_manager.dart';
import 'package:url_launcher/url_launcher.dart';

class UpgradeDialog extends StatelessWidget {
  final APIUpdateModel item;

  const UpgradeDialog(this.item, {super.key});

  // 是否為強制更新
  bool get isForced => item.forceUpdate == 1;

  // 根據 App 語言獲取相對應的更新訊息
  UpdateContentModel get content => isEN
      ? item.en.updateContent.first
      : isSC
      ? item.cn.updateContent.first
      : item.tc.updateContent.first;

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
              child: isForced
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
                // 左上: 漸變標題
                Positioned(
                  left: 16,
                  child: DigiplusGradientText(
                    local(context).upgrade_tip1('\n'),
                    style: TextStyle(
                      fontWeight: w800,
                      fontSize: 28,
                      height: 1,
                      fontStyle: FontStyle.italic,
                    ),
                    textAlign: isEN ? TextAlign.start : TextAlign.center,
                  ),
                ),

                // 右上: 火箭
                Positioned(
                  right: 16,
                  child: Image.asset('assets/images/profile/icon_rocket.png'),
                ),

                // 內文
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
                            Text(content.title, style: interStyle(w300, 13)),
                            12.heightSpace(),
                            Text(content.subtitle, style: interStyle(w300, 13)),
                            Spacer(),
                            initButtonView(context),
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
  Widget initButtonView(BuildContext context) {
    return isForced
        ? Row(
            children: [
              Expanded(
                child: initBtton(
                  local(context).quit,
                  style: 1,
                  onTap: () => exit(1),
                ),
              ), // 關閉 App
              16.widthSpace(),
              Expanded(
                child: initBtton(
                  local(context).upgrade_now,
                  onTap: () => didPressedUpgrade(),
                ),
              ),
            ],
          )
        : initBtton(
            local(context).upgrade_now,
            onTap: () => didPressedUpgrade(),
          );
  }

  // 初始化按鈕
  // style
  // 0: 紫色底
  // 1: 灰色底
  Widget initBtton(String title, {int style = 0, Function()? onTap}) {
    return GestureDetector(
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
    );
  }

  // 點擊: 升級
  void didPressedUpgrade() async {
    var url = Uri.parse(item.updateUrl);

    if (await canLaunchUrl(url)) {
      launchUrl(url);
    } else {
      print('鏈接有誤，配置的鏈接為: ${item.updateUrl}');
      Fluttertoast.showToast(msg: '链接有误!');
    }
  }
}
