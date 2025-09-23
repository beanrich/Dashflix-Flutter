import 'dart:io';

import 'package:dashflix/manager/news_manager.dart';
import 'package:dashflix/root/profile/delete_account_page.dart';
import 'package:dashflix/root/profile/simple_web_page.dart';
import 'package:dashflix/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:open_settings_plus/core/open_settings_plus.dart';

class SettingProvider extends ChangeNotifier {
  bool isEnableNotification = false; // 是否啟用推播
  double cacheSize = 3900000;

  //
  SettingProvider() {
    //
    sdfwer();
  }

  // 檢查推播授權狀態
  void sdfwer() async {
    WidgetsFlutterBinding.ensureInitialized();
    // await Permission.notification.isDenied.then((value) {
    //   if (value) {
    //     Permission.notification.request();
    //   }
    // });
  }

  // App 回到前景
  void appDidAppear() {
    isEnableNotification = true;
    notifyListeners();
  }

  // 點擊: 隱私政策
  void didPressedPrivacyPolicy(BuildContext context) {
    Get.to(
      SimpleWebPage(
        local(context).privacy_policy,
        content: newsPrivacyPolicy.n_content,
      ),
    );
  }

  // 點擊: 用戶協議
  void didPressedUserAgreement(BuildContext context) {
    Get.to(
      SimpleWebPage(
        local(context).user_agreement,
        content: newsUserAgreement.n_content,
      ),
    );
  }

  // 點擊: 反饋
  void didPressedFeedback() {
    cacheSize = 0;
    notifyListeners();
  }

  // 點擊: 刪除帳號
  void didPressedDeleteAccount() {
    Get.to(DeleteAccountPage());
  }

  // 點擊: 推播通知
  void didPressedPushNotification() {
    // 防呆: 已啟用通知的就不再跳轉
    if (isEnableNotification) return;

    // 開啟通知中心
    if (Platform.isAndroid) {
      OpenSettingsPlusAndroid().notification();
    } else if (Platform.isIOS) {
      OpenSettingsPlusIOS().settings();
    }
  }
}
