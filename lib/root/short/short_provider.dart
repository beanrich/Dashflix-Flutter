import 'package:dashflix/root/short/short_detail_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/utils.dart';

class ShortProvider extends ChangeNotifier {
  // 已切換到當前分頁
  void didSwitchToCurrentTab() {
    print('load data');
  }

  // 點擊: 觀看全部影集
  void didPressedWatchAll() {
    Get.to(ShortDetailPage());
  }
}
