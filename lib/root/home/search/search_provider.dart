import 'package:dashflix/apis/api_interface.dart';
import 'package:dashflix/models/media_model.dart';
import 'package:dashflix/root/short/media_detail/media_detail_page.dart';
import 'package:dashflix/root/short/media_detail/media_detail_provider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/state_manager.dart';
import 'package:provider/provider.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class SearchProvider extends ChangeNotifier {
  var textController = TextEditingController();
  var refreshController = RefreshController();

  List<MediaModel> items = [];

  //
  SearchProvider() {
    loadData();
  }

  //
  Future loadData() async {
    print('loadData');
    items = await api.doSearch('My');
    notifyListeners();
  }

  // 下拉刷新
  void onRefresh() async {
    print('onRefresh');
    await loadData();
    endRefresh();
  }

  // 上拉加載
  void onLoading() {
    print('onLoading');
    endRefresh();
  }

  // 結束刷新
  void endRefresh() {
    if (refreshController.isRefresh) refreshController.refreshCompleted();
    if (refreshController.isLoading) refreshController.loadComplete();
  }

  // 點擊: 搜索結果
  void didPressedMedia(MediaModel item) {
    Get.to(
      ChangeNotifierProvider(
        create: (context) => MediaDetailProvider(
          theaterId: item.theater_id,
          initialIndex: item.chapter_id,
        ),
        child: MediaDetailPage(),
      ),
    );
  }
}
