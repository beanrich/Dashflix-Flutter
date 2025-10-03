import 'package:dashflix/apis/api_interface.dart';
import 'package:dashflix/manager/news_manager.dart';
import 'package:dashflix/models/home_channel_column_model.dart';
import 'package:dashflix/models/home_channel_media_model.dart';
import 'package:dashflix/models/media_model.dart';
import 'package:dashflix/root/home/home_provider.dart';
import 'package:dashflix/root/root_provider.dart';
import 'package:dashflix/root/short/media_detail/media_detail_page.dart';
import 'package:dashflix/root/short/media_detail/media_detail_provider.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/route_manager.dart';
import 'package:provider/provider.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class HomeChannelProvider extends ChangeNotifier {
  late BuildContext? context;
  int index = 0;
  int channelId = 0;
  RefreshController refreshController = RefreshController();

  //
  List<HomeChannelMediaModel> items = [];

  //
  HomeChannelProvider(int index, int channelId) {
    this.index = index;
    this.channelId = channelId;

    //
    items = homeChannelMediaItems[index];
  }

  // 設置 BuildContext
  void setBuildContext(BuildContext context) {
    // if (context.mounted && (this.context == null || this.context != context)) {
    //   this.context = context;
    // }
  }

  //
  Future loadData() async {
    items = await api.loadHomeMediaList(channelId);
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
  void didPressedMedia(HomeChannelColumnModel item) {
    Get.to(
      ChangeNotifierProvider(
        create: (context) => MediaDetailProvider(
          theaterId: item.jump_info.theater_id,
          initialIndex: item.jump_info.chapter_id,
        ),
        child: MediaDetailPage(),
      ),
    )?.then((_) {
      if (globalContext != null) {
        globalContext!.read<HomeProvider>().loadWatchedHistory();
      }
    });
  }
}
