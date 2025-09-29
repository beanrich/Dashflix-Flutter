import 'package:flutter/material.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class InboxProvider extends ChangeNotifier {
  List<int> items = [];

  final RefreshController refreshController = RefreshController();

  //
  void onRefresh() {
    endRefresh();
  }

  //
  void onLoading() {
    endRefresh();
  }

  void endRefresh() {
    if (refreshController.isRefresh) refreshController.refreshCompleted();
    if (refreshController.isLoading) refreshController.loadComplete();
  }

  // 點擊:
  void didPressedAt(int index) {
    print('did pressed at $index');
  }
}
