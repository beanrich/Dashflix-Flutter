import 'dart:io';

import 'package:dashflix/apis/interface.dart';
import 'package:dashflix/manager/news_manager.dart';
import 'package:dashflix/root/root_page.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';

class WelcomeProvider with ChangeNotifier {
  int stepTotal = 3;
  int stepCount = 0;

  WelcomeProvider() {
    init();
  }

  // 啟動初始化
  void init() async {
    await doDeviceLogin();
    addStepCount();
    loadData();
  }

  // 預加載數據
  void loadData() async {
    // news_id
    // 3007: 隱私政策
    // 3008: 用戶協議
    loadNews(newsId: '3007').then((item) {
      if (item == null) return;
      newsPrivacyPolicy = item;

      addStepCount();

      jumpToRootPage();
    });
    loadNews(newsId: '3008').then((item) {
      if (item == null) return;
      newsUserAgreement = item;

      addStepCount();

      jumpToRootPage();
    });
  }

  void addStepCount() {
    stepCount += 1;
    notifyListeners();
  }

  //
  void jumpToRootPage() {
    if (stepCount != stepTotal) return;

    Get.offAll(RootPage());
  }
}
