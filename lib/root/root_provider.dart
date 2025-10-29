import 'dart:async';

import 'package:dashflix/apis/api_interface.dart';
import 'package:dashflix/config.dart';
import 'package:dashflix/manager/app_cache.dart';
import 'package:dashflix/models/watch_history_model.dart';
import 'package:dashflix/root/home/home_provider.dart';
import 'package:dashflix/root/home/upgrade_dialog.dart';
import 'package:dashflix/root/profile/profile_provider.dart';
import 'package:dashflix/root/short/media_provider.dart';
import 'package:dashflix/root/store/store_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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
  void checkUpgrade() async {
    bool status = updateModel.isNeedUpgrade();

    // 顯示升級彈窗
    if (status && context != null) {
      showDialog(
        context: context!,
        barrierDismissible: false, // 禁止: 點擊陰影關閉
        builder: (context) => UpgradeDialog(updateModel),
      );
    }
  }

  // 變更: 頁面
  void changePage(int index) {
    pageIndex = index;
    notifyListeners();
  }

  // 點擊: 底部分頁
  void didPressedAt(int index) {
    // 防呆: 點擊相同模塊, 但排除"我的"模塊
    if (index == pageIndex && index != 4) {
      return;
    }

    //
    changePage(index);

    // 防呆
    if (context == null) return;

    // 短劇
    context!.read<MediaProvider>().didSwitchedTab(index);

    //
    switch (index) {
      case 0:
        context!.read<HomeProvider>().didSwitchToCurrentTab();
        break;
      case 1:
        context!.read<MediaProvider>().didSwitchToCurrentTab();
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
