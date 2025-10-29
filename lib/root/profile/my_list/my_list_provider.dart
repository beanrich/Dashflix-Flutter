import 'package:dashflix/apis/api_interface.dart';
import 'package:dashflix/models/collect_model.dart';
import 'package:dashflix/root/short/media_detail/media_detail_page.dart';
import 'package:dashflix/root/short/media_detail/media_detail_provider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class MyListProvider extends ChangeNotifier {
  RefreshController refreshController = RefreshController();
  List<CollectModel> items = [];

  MyListProvider() {
    loadData();
  }

  //
  void loadData() async {
    items = await api.loadCollectHistory();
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

  // 點擊: 劇集
  void didPressedAt(CollectModel item) {
    print(item.theaterId);
    print(item.chapterId);
    return;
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
}
