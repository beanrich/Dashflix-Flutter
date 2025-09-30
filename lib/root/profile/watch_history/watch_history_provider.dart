import 'package:dashflix/root/short/media_detail/media_detail_page.dart';
import 'package:dashflix/root/short/media_detail/media_detail_provider.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/get_core.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:provider/provider.dart';

class WatchHistoryProvider extends ChangeNotifier {
  bool isEditedMode = false; // 是否為編輯模式
  bool isSelectedAll = false; // 是否為全選
  List<int> items = [];
  List<int> selectedItems = [];

  // 填充假數據
  WatchHistoryProvider() {
    for (var i = 0; i < 10; i++) {
      items.add(i);
    }
  }

  bool isSelectAll() {
    return selectedItems.length == items.length;
  }

  // 是否已選中特定 item
  bool isSelectedItem(int index) {
    for (var i = 0; i < selectedItems.length; i++) {
      if (selectedItems[i] == index) {
        return true;
      }
    }
    return false;
  }

  // 點擊: 返回/全選按鈕
  void didPressedBack() {
    if (isEditedMode) {
      selectedItems.clear();
      if (isSelectedAll != true) {
        for (var i = 0; i < items.length; i++) {
          selectedItems.add(i);
        }
      }
      isSelectedAll = isSelectAll();

      notifyListeners();
    } else {
      Get.back();
    }
  }

  // 點擊: 右上的筆
  void didPressedPen() {
    isEditedMode = !isEditedMode;
    selectedItems = [];
    notifyListeners();
  }

  // 點擊: 選擇/取消選擇 特定劇集
  void didSelectedItem(int index) {
    // 先判斷是否已選擇 => 刪除
    for (var i = 0; i < selectedItems.length; i++) {
      if (selectedItems[i] == index) {
        selectedItems.removeAt(i);
        isSelectedAll = isSelectAll();
        notifyListeners();
        return;
      }
    }

    // 未選擇 => 添加
    selectedItems.add(index);
    isSelectedAll = isSelectAll();
    notifyListeners();
  }

  // 點擊: 劇集
  void didPressedItem(int index) {
    Get.to(
      ChangeNotifierProvider(
        create: (context) => MediaDetailProvider(),
        child: ShortDetailPage(),
      ),
    );
  }

  // 點擊: 刪除
  void didPressedDelete() {
    if (selectedItems.isEmpty) return;

    print('did pressed delete');

    notifyListeners();
  }
}
