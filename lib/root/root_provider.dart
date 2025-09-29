import 'dart:async';

import 'package:dashflix/config.dart';
import 'package:dashflix/manager/news_manager.dart';
import 'package:dashflix/root/home/home_provider.dart';
import 'package:dashflix/root/home/upgrade_dialog.dart';
import 'package:dashflix/root/profile/profile_provider.dart';
import 'package:dashflix/root/short/short_provider.dart';
import 'package:dashflix/root/store/store_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class RootProvider extends ChangeNotifier {
  BuildContext? context;
  int pageIndex = 0; // 預設: 首頁

  RootProvider() {
    // 檢查更新
    Timer.periodic(Duration(seconds: 1), (timer) {
      timer.cancel();
      checkUpgrade();
    });
  }

  // 檢查更新
  void checkUpgrade() {
    //
    String latestVersion = updateModel.latestVersion;
    latestVersion = latestVersion.replaceAll('v', '');
    latestVersion = latestVersion.replaceAll('V', '');

    bool status = isNeedUpgrade(latestVersion);

    // 顯示升級彈窗
    if (status && context != null) {
      showDialog(
        context: context!,
        barrierDismissible: false, // 禁止: 點擊陰影關閉
        builder: (context) => UpgradeDialog(updateModel),
      );
    }
  }

  // 判斷: 是否需要升級
  bool isNeedUpgrade(String targetVersion) {
    // 轉化本地版本號為 List<int>
    var currentSplit = APP_VERSION.split('.');
    List<int> currentValue = [];
    for (var i = 0; i < currentSplit.length; i++) {
      currentValue.add(int.tryParse(currentSplit[i]) ?? 0);
    }

    // 轉化目標版本號為 List<int>
    var targetSplit = targetVersion.split('.');
    List<int> targetValues = [];
    for (var i = 0; i < targetSplit.length; i++) {
      targetValues.add(int.tryParse(targetSplit[i]) ?? 0);
    }

    // 比較最高位
    if (targetValues[0] > currentValue[0]) {
      return true;
    }

    // 比較中間位
    if (targetValues[0] == currentValue[0]) {
      if (targetValues[1] > currentValue[1]) {
        return true;
      }

      // 比較最末位
      if (targetValues[1] == currentValue[1]) {
        if (targetValues[2] > currentValue[2]) {
          return true;
        }
      }
    }

    return false;
  }

  // 變更: 頁面
  void changePage(int index) {
    pageIndex = index;
    notifyListeners();
  }

  // 點擊: 底部分頁
  void didPressedAt(int index) {
    // 防呆: 點擊相同模塊
    if (index == pageIndex) return;

    //
    changePage(index);

    // 防呆
    if (context == null) return;

    //
    switch (index) {
      case 0:
        context!.read<HomeProvider>().didSwitchToCurrentTab();
        break;
      case 1:
        context!.read<ShortProvider>().didSwitchToCurrentTab();
        break;
      case 2:
        context!.read<StoreProvider>().didSwitchToCurrentTab();
        break;
      case 3:
        context!.read<StoreProvider>().didSwitchToCurrentTab();
        break;
      case 4:
        context!.read<ProfileProvider>().didSwitchToCurrentTab(context!);
        break;
    }
  }
}
