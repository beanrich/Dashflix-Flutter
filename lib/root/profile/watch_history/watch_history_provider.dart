import 'package:dashflix/apis/api_interface.dart';
import 'package:dashflix/models/watch_history_model.dart';
import 'package:dashflix/root/short/media_detail/media_detail_page.dart';
import 'package:dashflix/root/short/media_detail/media_detail_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get_core/get_core.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:provider/provider.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class WatchHistoryProvider extends ChangeNotifier {
  final refreshController = RefreshController();
  bool isEditedMode = false; // 是否為編輯模式
  bool isSelectedAll = false; // 是否為全選
  List<WatchHistoryModel> items = [];
  List<WatchHistoryModel> selectedItems = [];

  // 填充假數據
  WatchHistoryProvider() {
    loadData();
  }

  //
  Future loadData({bool isMore = false}) async {
    print('loadData');
    int pageIndex = 1;

    List<WatchHistoryModel> items = await api.loadWatchHistory(
      pageIndex: pageIndex,
    );

    isMore ? this.items.addAll(items) : this.items = items;

    notifyListeners();
  }

  // 下拉刷新
  void onRefresh() {
    loadData();
    endRefresh();
  }

  // 上拉加載
  void onLoading() {
    endRefresh();
  }

  // 結束刷新
  void endRefresh() {
    if (refreshController.isRefresh) refreshController.refreshCompleted();
    if (refreshController.isLoading) refreshController.loadComplete();
  }

  bool isSelectAll() {
    return selectedItems.length == items.length;
  }

  // 是否已選中特定 item
  bool isSelectedItem(WatchHistoryModel item) {
    for (var i = 0; i < selectedItems.length; i++) {
      if (selectedItems[i].theaterId == item.theaterId) {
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
          selectedItems.add(items[i]);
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
  void didSelectedItem(WatchHistoryModel item) {
    // 先判斷是否已選擇 => 刪除
    for (var i = 0; i < selectedItems.length; i++) {
      if (selectedItems[i].theaterId == item.theaterId) {
        selectedItems.removeAt(i);
        isSelectedAll = isSelectAll();
        notifyListeners();
        return;
      }
    }

    // 未選擇 => 添加
    selectedItems.add(item);
    isSelectedAll = isSelectAll();
    notifyListeners();
  }

  // 點擊: 劇集
  void didPressedItem(WatchHistoryModel item) {
    Get.to(
      ChangeNotifierProvider(
        create: (context) => MediaDetailProvider(
          theaterId: item.theaterId,
          initialIndex: item.chapterId,
        ),
        child: MediaDetailPage(),
      ),
    )?.then((_) {
      refreshController.requestRefresh();
    });
  }

  // 點擊: 刪除
  void didPressedDelete() async {
    // 防呆: 未選擇任何視頻
    if (selectedItems.isEmpty) return;

    List<String> ids = [];
    for (var i = 0; i < selectedItems.length; i++) {
      ids.add(selectedItems[i].theaterId.toString());
    }

    SmartDialog.showLoading();
    await api.deleteWatchHistory(ids);
    // items = await api.loadWatchHistory();
    await loadData();

    // 操作删除观影纪录时，当删除后
    // 1. 列表仍保有数据 => 保留在编辑模式
    // 2. 列表没有数据 => 结束编辑模式
    isEditedMode = items.length - ids.length > 0;

    //
    selectedItems.clear();
    SmartDialog.dismiss();

    notifyListeners();
  }
}
