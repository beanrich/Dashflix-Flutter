import 'package:dashflix/apis/api_interface.dart';
import 'package:dashflix/models/bonus_acquisition_history_model.dart';
import 'package:flutter/material.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class BonusAcquisitionHistoryProvider extends ChangeNotifier {
  final RefreshController refreshController = RefreshController();
  List<BonusAcquisitionHistoryModel> items = [];

  BonusAcquisitionHistoryProvider() {
    loadData();
  }

  // 獲取: 數據
  void loadData() async {
    items = await api.loadBonusAcquisitionHistory(pageIndex: 1);
    notifyListeners();
  }

  // 下拉刷新
  void onRefresh() {
    loadData();
    endRefresh();

    // readProvider2(context).loadData();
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

  //
  void aaaa() async {
    await api.loadBonusAcquisitionHistory();
  }

  // 點擊: 紀錄
  void didPressedAt(BonusAcquisitionHistoryModel item) {
    print('didPressedAt ${item.coinAmount}');
  }
}
