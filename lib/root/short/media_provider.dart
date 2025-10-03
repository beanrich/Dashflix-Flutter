import 'package:dashflix/apis/api_interface.dart';
import 'package:dashflix/root/short/media_detail/media_detail_page.dart';
import 'package:dashflix/root/short/media_detail/media_detail_provider.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/utils.dart';
import 'package:provider/provider.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class ShortProvider extends ChangeNotifier {
  RefreshController refreshController = RefreshController();
  List<int> items = [];
  String mediaUrl = '';

  ShortProvider() {}

  Future loadData() async {
    await api.loadShortMedias();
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

  // 已切換到當前分頁
  void didSwitchToCurrentTab() {
    print('load data');
  }

  // 已改變頁面索引
  void didChangedPage(int index) {
    //
    print('didChangedPage');
  }

  // 點擊: 觀看全部劇集
  void didPressedWatchAll() {
    Get.to(
      ChangeNotifierProvider(
        create: (context) => MediaDetailProvider(),
        child: MediaDetailPage(),
      ),
    );
  }
}
