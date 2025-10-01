import 'package:flutter/material.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class InboxProvider extends ChangeNotifier {
  List<int> items = [];

  final RefreshController refreshController = RefreshController();

  // 下拉刷新
  void onRefresh() {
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

  // 點擊:
  void didPressedAt(int index) {
    print('did pressed at $index');
  }
}
