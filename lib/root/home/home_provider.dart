import 'dart:async';

import 'package:dashflix/config.dart';
import 'package:dashflix/root/home/update_dialog.dart';
import 'package:dashflix/root/short/short_detail_page.dart';
import 'package:dashflix/utils/extension/text.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/state_manager.dart';

class HomeProvider extends ChangeNotifier {
  // 頻道相關
  var channelItems = ['For You', 'New', 'Original', 'Revenger', 'Kin'];
  int channelIndex = 0;
  var channelItemWidth = [];
  bool isAnimation = false;
  double smileOffset = 0;

  late PageController? pageController;

  //
  bool isDisplayWatchedView = true;

  //
  HomeProvider() {
    //
    pageController = PageController(initialPage: 0);

    // 臨時
    initSmileLocation();

    //
    modifyUpgrade('v2.9.9');
  }

  // 臨時
  void initSmileLocation() {
    Timer(Duration(milliseconds: 100), () {
      moveSmileToPage(channelIndex);
    });
  }

  // 驗證: 是否需要升級
  void modifyUpgrade(String text) {
    text = text.replaceAll('v', '');
    text = text.replaceAll('V', '');

    var result = isNeedUpgrade(text);

    print(result ? '需要升級' : '不需升級');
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

  // 已切換到當前分頁
  void didSwitchToCurrentTab() {
    print('load data');
  }

  // 切換頻道列表
  void didChangedPage(int index) {
    // 動畫中不觸發
    if (isAnimation) return;

    // 移動微笑符號到指定頁面
    moveSmileToPage(index);

    channelIndex = index;

    notifyListeners();
  }

  // 點擊: 頻道標題
  void didPressedChannel(int index) {
    // 防呆: 點擊同一頁
    if (index == channelIndex) return;

    // 移動微笑符號到指定頁面
    moveSmileToPage(index);

    isAnimation = true;

    // 動畫滾到選中頁面
    pageController
        ?.animateToPage(
          index,
          duration: Duration(milliseconds: 500),
          curve: Curves.fastOutSlowIn,
        )
        .then((value) {
          isAnimation = false;
        });

    notifyListeners();
  }

  // 移動微笑符號到指定頁面
  void moveSmileToPage(int index) {
    // 防呆: 動畫滾動中
    if (isAnimation) return;

    double offset = 0;

    // 每次皆重新計算各頻道標題所佔用的寬度，因為選中的頻道文字會被放大
    calculateAllChannelsTitleWidth(index);

    // 計算偏移量
    for (var i = 0; i < channelItems.length; i++) {
      if (i == index) {
        offset += 0.5 * channelItemWidth[i];
        break;
      } else {
        offset += channelItemWidth[i];
      }
    }

    // 微笑符號寬 16
    offset -= index == channelItems.length - 1 ? 0 : 8;

    smileOffset = offset;
    channelIndex = index;

    notifyListeners();
  }

  // 計算: 各頻道標題所佔用的寬度
  void calculateAllChannelsTitleWidth(int targetPageIndex) {
    channelItemWidth.clear();
    for (var i = 0; i < channelItems.length; i++) {
      TextStyle style = i == targetPageIndex ? inter600_18 : inter400_14_50;

      Size textSize = channelItems[i].size(style);

      channelItemWidth.add(12 + textSize.width + 12);
    }
  }

  // 點擊: 左上 Logo
  void didPressedLogo(BuildContext context) {
    // 顯示升級彈窗
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return UpdateDialog();
      },
    );
  }

  // 點擊: 劇集
  void didPressedMedia() {
    Get.to(ShortDetailPage());
  }

  // 點擊: 關閉最近看過的劇集
  void didPressedCoseWatchedView() {
    isDisplayWatchedView = false;
    notifyListeners();
  }
}
