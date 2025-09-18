import 'dart:io';

import 'package:dashflix/manager/news_manager.dart';
import 'package:dashflix/root/profile/delete_account_page.dart';
import 'package:dashflix/root/profile/sdfowo.dart';
import 'package:dashflix/root/profile/simple_web_page.dart';
import 'package:dashflix/utils/colors.dart';
import 'package:dashflix/utils/digiplus_widgets/navigation_bar.dart';
import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:open_settings_plus/core/open_settings_plus.dart';

class SettingPage extends StatefulWidget {
  const SettingPage({super.key});

  @override
  SettingPageState createState() => SettingPageState();
}

class SettingPageState extends State<SettingPage> {
  bool isEnableNotification = false;
  double cacheSize = 3900000;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR_PRIMARY,
      body: Stack(
        children: [
          BackgroundTopImage(),

          Column(
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12),
                child: DigiPlusNavigationBar(
                  'Account Setting(待完善)',
                  showBack: true,
                  titleTextAlign: TextAlign.center,
                  // rightWidget: GestureDetector(
                  //   child: Container(
                  //     width: 32,
                  //     height: 32,
                  //     color: Colors.red,
                  //     child: Image.asset('assets/images/'),
                  //   ),
                  // ),
                ),
              ),

              // 功能列表
              ListView(
                padding: EdgeInsets.zero,
                shrinkWrap: true,
                children: [
                  initCell(
                    'Privacy Policy',
                    style: 0,
                    onTap: () {
                      Get.to(
                        SimpleWebPage(
                          'Privacy Policy',
                          content: newsPrivacyPolicy.n_content,
                        ),
                      );
                    },
                  ),
                  initCell(
                    'User Agreement',
                    style: 0,
                    onTap: () {
                      Get.to(
                        SimpleWebPage(
                          'Privacy Policy',
                          content: newsUserAgreement.n_content,
                        ),
                      );
                    },
                  ),
                  initCell(
                    'Feedback',
                    style: 2,
                    onTap: () {
                      setState(() {
                        cacheSize = 0;
                      });
                    },
                  ),
                  initCell(
                    'Delete Account',
                    style: 0,
                    onTap: () {
                      Get.to(DeleteAccountPage());
                    },
                  ),
                  initCell(
                    'Enable Push Notifications',
                    style: 1,
                    switchValue: isEnableNotification,
                    onTap: () {
                      // 防呆: 已啟用通知的就不再跳轉
                      if (isEnableNotification) return;

                      // 開啟通知中心
                      if (Platform.isAndroid) {
                        OpenSettingsPlusAndroid().notification();
                      } else if (Platform.isIOS) {
                        OpenSettingsPlusIOS().settings();
                      }
                    },
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  // style
  // 0: 標題 + 右箭頭
  // 1: 標題 + 選擇開關
  // 2: 清除緩存專用
  Widget initCell(
    String title, {
    required int style,
    Function()? onTap,
    bool? switchValue,
  }) {
    return GestureDetector(
      onTap: () {
        if (style != 0 && style != 1) return;
        if (onTap != null) onTap();
      },
      child: Container(
        height: 48,
        padding: EdgeInsets.symmetric(horizontal: 16),
        color: Colors.transparent,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title, style: inter500_14),
            if (style == 0)
              Image.asset('assets/images/utils/icon_arrow_forward_24.png'),
            if (style == 1)
              Switch(
                value: switchValue ?? false,
                onChanged: null,
                activeTrackColor: Color(0xFF0BE1AF),
              ),
            if (style == 2)
              Row(
                children: [
                  Text(formatCacheSizeString(), style: inter400_12),
                  12.widthSpace(),
                  GestureDetector(
                    onTap: onTap,
                    child: Container(
                      width: 56,
                      height: 26,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(13),
                        gradient: LinearGradient(
                          colors: [Color(0xFF5718CC), Color(0xFF9459FF)],
                          begin: AlignmentGeometry.centerLeft,
                          end: AlignmentGeometry.centerRight,
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Text('Clear', style: inter400_14),
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }

  // 格式化輸出: 緩存大小
  String formatCacheSizeString() {
    return cacheSize == 0
        ? ''
        : NumberFormat.compactCurrency(
            decimalDigits: cacheSize >= 1000 ? 2 : 0,
            symbol: '',
          ).format(cacheSize).toString();
  }
}
