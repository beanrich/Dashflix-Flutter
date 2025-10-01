import 'package:dashflix/apis/api_interface.dart';
import 'package:dashflix/models/payment_history_model.dart';
import 'package:flutter/material.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class TopUpHistoryProvider extends ChangeNotifier {
  final RefreshController refreshController = RefreshController();
  List<PaymentHistoryModel> items = [];

  TopUpHistoryProvider() {
    // for (var i = 0; i < 10; i++) {
    //   items.add(i);
    // }
    loadData();
  }

  // 加載: 數據
  void loadData({int pageIndex = 1}) async {
    items = await api.loadPaymentHistory();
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

  // 點擊: 紀錄
  void didPressedAt(int index) {
    print('didPressedAt $index');
  }
}
