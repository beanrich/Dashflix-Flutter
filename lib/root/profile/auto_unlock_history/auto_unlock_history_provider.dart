import 'package:dashflix/apis/api_interface.dart';
import 'package:dashflix/models/collect_model.dart';
import 'package:flutter/material.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class AutoUnlockHistoryProvider extends ChangeNotifier {
  final RefreshController refreshController = RefreshController();
  List<CollectModel> items = [];

  AutoUnlockHistoryProvider() {
    onRefresh();
  }

  // 下拉刷新
  void onRefresh() async {
    items = await api.loadAutoUnlockHistory();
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

  // 點擊: 紀錄
  void didPressedAt(int int) {
    print('didPressedAt');
  }
}
