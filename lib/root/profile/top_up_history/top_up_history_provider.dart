import 'package:dashflix/apis/api_interface.dart';
import 'package:dashflix/models/payment_history_model.dart';
import 'package:flutter/material.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class TopUpHistoryProvider extends ChangeNotifier {
  final RefreshController refreshController = RefreshController();
  List<PaymentHistoryModel> items = [];

  TopUpHistoryProvider() {
    loadData();
  }

  // 加載: 數據
  void loadData({int pageIndex = 1}) async {
    var newItems = await api.loadRechargeHistory(pageIndex);

    if (pageIndex == 1) {
      items = newItems;
    } else {
      items.addAll(newItems);
    }

    notifyListeners();
  }

  // 下拉刷新
  void onRefresh() {
    loadData(pageIndex: 1);
    endRefresh();
  }

  // 上拉加載
  void onLoading() {
    int pageIndex = (items.length / 10).toInt() + 1;
    loadData(pageIndex: pageIndex);

    endRefresh();
  }

  // 結束刷新
  void endRefresh() {
    if (refreshController.isRefresh) refreshController.refreshCompleted();
    if (refreshController.isLoading) refreshController.loadComplete();
  }

  // 點擊: 紀錄
  void didPressedAt(PaymentHistoryModel item) {
    print('didPressedAt ${item.recordId}');
  }
}
