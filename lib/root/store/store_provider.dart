import 'package:dashflix/apis/api_interface.dart';
import 'package:dashflix/root/store/store_info_dialog.dart';
import 'package:dashflix/root/store/subscription_success_dialog.dart';
import 'package:flutter/material.dart';

class StoreProvider extends ChangeNotifier {
  bool isShowBack = false; // 是否展示返回按鈕

  //
  StoreProvider({bool showBack = false}) {
    isShowBack = showBack;
    loadData();
  }

  void loadData() async {
    await loadPaymentMethodList();
  }

  // 已切換到當前分頁
  void didSwitchToCurrentTab() {
    print('load data');
  }

  // 點擊: 導航列右側的信息按鈕
  void didPressedInfo(BuildContext context) {
    loadData();
    return;
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return StoreInfoDialog();
      },
    );
  }

  // 點擊: 套餐按鈕
  void didPressedPackage(int index) {
    print('didPressedPackage $index');
  }

  // 訂閱成功 => 顯示訂閱成功彈窗
  void didSubscriptionSuccessful(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return SubscriptionSuccessDialog();
      },
    );
  }
}
