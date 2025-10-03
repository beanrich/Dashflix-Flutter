import 'package:dashflix/root/short/media_detail/media_detail_page.dart';
import 'package:dashflix/root/short/media_detail/media_detail_provider.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/route_manager.dart';
import 'package:provider/provider.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class HomeChannelProvider extends ChangeNotifier {
  RefreshController refreshController = RefreshController();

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

  // 點擊: 劇集
  void didPressedMedia(int index) {
    Get.to(
      ChangeNotifierProvider(
        create: (context) =>
            MediaDetailProvider(theaterId: 1041, initialIndex: 0),
        child: MediaDetailPage(),
      ),
    );
  }
}
