import 'package:dashflix/root/home/home_provider.dart';
import 'package:dashflix/root/profile/profile_provider.dart';
import 'package:dashflix/root/short/short_provider.dart';
import 'package:dashflix/root/store/store_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class RootProvider extends ChangeNotifier {
  BuildContext? context;
  int pageIndex = 0; // 預設: 首頁

  // 變更: 頁面
  void changePage(int index) {
    pageIndex = index;
    notifyListeners();
  }

  // 點擊: 底部分頁
  void didPressedAt(int index) {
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
        context!.read<ProfileProvider>().didSwitchToCurrentTab();
        break;
    }
  }
}
