import 'package:dashflix/apis/api_interface.dart';
import 'package:dashflix/manager/app_cache.dart';
import 'package:dashflix/models/home_channel_column_model.dart';
import 'package:dashflix/models/home_channel_media_model.dart';
import 'package:dashflix/models/media_model.dart';
import 'package:dashflix/root/home/home_provider.dart';
import 'package:dashflix/root/root_provider.dart';
import 'package:dashflix/root/short/media_detail/media_detail_page.dart';
import 'package:dashflix/root/short/media_detail/media_detail_provider.dart';
import 'package:dashflix/utils/service.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/route_manager.dart';
import 'package:provider/provider.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class HomeChannelProvider extends ChangeNotifier {
  // 外部傳入
  int index = 0;
  int channelId = 0;

  //
  late BuildContext? context;
  RefreshController refreshController = RefreshController();

  //
  List<HomeChannelMediaModel> items = [];

  //
  HomeChannelProvider(int channelId, {required int index}) {
    this.index = index;
    this.channelId = channelId;

    // 第一個頻道的數據已在 welcome_provider 進行預加載
    if (index == 0) {
      items = homeFirstChannelMediaItems;
    }
  }

  //
  Future loadData() async {
    items = await api.loadHomeMediaList(channelId: channelId);
    notifyListeners();
  }

  // 下拉刷新
  void onRefresh() async {
    await loadData();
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
      if (globalContext.mounted) {
        globalContext.read<HomeProvider>().loadWatchedHistory();
      }
    });
  }
}
