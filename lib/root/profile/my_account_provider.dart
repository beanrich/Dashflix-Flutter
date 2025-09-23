import 'package:dashflix/root/store/store_page.dart';
import 'package:dashflix/root/store/store_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/src/change_notifier_provider.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/utils.dart';

class MyAccountProvider extends ChangeNotifier {
  // 點擊: 充值
  void didPressedTopUp() {
    Get.to(
      ChangeNotifierProvider(
        create: (_) => StoreProvider(showBack: true),
        child: StorePage(),
      ),
    );
  }

  // 點擊: 充值紀錄
  void didPressedTopUpHistory() {
    print('didPressedTopUpHistory');
  }

  // 點擊: 影集解鎖紀錄
  void didPressedDramaUnlockHistory() {
    print('didPressedDramaUnlockHistory');
  }

  // 點擊: 自動解鎖紀錄
  void didPressedAutoLockHistory() {
    print('didPressedAutoLockHistory');
  }

  // 點擊: 獎金紀錄
  void didPressedBonusHistory() {
    print('didPressedBonusHistory');
  }
}
