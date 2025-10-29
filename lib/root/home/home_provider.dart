import 'dart:async';
import 'dart:io';

import 'package:dashflix/apis/api_interface.dart';
import 'package:dashflix/config.dart';
import 'package:dashflix/manager/app_cache.dart';
import 'package:dashflix/models/home_channel_model.dart';
import 'package:dashflix/models/user_provider.dart';
import 'package:dashflix/models/watch_history_model.dart';
import 'package:dashflix/root/home/home_channel/home_channel_provider.dart';
import 'package:dashflix/root/home/search/search_page.dart';
import 'package:dashflix/root/home/search/search_provider.dart';
import 'package:dashflix/root/home/upgrade_dialog.dart';
import 'package:dashflix/root/short/media_detail/media_detail_page.dart';
import 'package:dashflix/root/short/media_detail/media_detail_provider.dart';
import 'package:dashflix/utils/extension/text.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/state_manager.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:provider/provider.dart';

class HomeProvider extends ChangeNotifier {
  List<HomeChannelModel> channelItems = [];

  // 頻道相關
  // var channelItems = ['For You', 'New', 'Original', 'Revenger', 'Kin'];
  int channelIndex = 0;
  var channelItemWidth = [];
  bool isAnimation = false;
  double smileOffset = 0;

  late PageController? pageController;

  //
  List<WatchHistoryModel> watchedHistory = []; // 觀影歷史
  bool isDisplayWatchedView = true;

  List<HomeChannelProvider> channelProviders = [];

  //
  HomeProvider() {
    //
    pageController = PageController(initialPage: 0);

    //
    // channelItems = homeChannelItems;

    //
    for (int i = 0; i < homeChannelItems.length; i++) {
      var item = homeChannelItems[i];

      if (item.column_type_id > 0) {
        channelItems.add(item);
        channelProviders.add(
          HomeChannelProvider(item.column_type_id, index: i),
        );
      }
    }

    // notifyListeners();

    // 臨時
    // initSmileLocation();
    // loadWatchedHistory();
  }

  // 臨時
  void initSmileLocation() async {
    Timer(Duration(milliseconds: 100), () {
      moveSmileToPage(channelIndex);
    });
  }

  // 獲取: 觀影歷史
  void loadWatchedHistory() async {
    print('loadWatchedHistory');
    // if (userReadProvider(context).isVisitor) {return;}
    watchedHistory = await api.loadWatchHistory(pageIndex: 1);
    isDisplayWatchedView = watchedHistory.isNotEmpty;
    print(isDisplayWatchedView);
    print(watchedHistory);
    notifyListeners();
  }

  // 已切換到當前分頁
  void didSwitchToCurrentTab() {
    loadWatchedHistory();
  }

  // 點擊: 搜索條
  void didPressedSearchBar() {
    Get.to(
      ChangeNotifierProvider(
        create: (context) => SearchProvider(),
        child: SearchPage(),
      ),
    );
  }

  // 切換頻道列表
  void didChangedPage(int index) {
    // 動畫中不觸發
    if (isAnimation) return;

    // 移動微笑符號到指定頁面
    moveSmileToPage(index);

    channelIndex = index;

    notifyListeners();
  }

  // 點擊: 頻道標題
  void didPressedChannel(int index) {
    // 防呆: 點擊同一頁
    if (index == channelIndex) return;

    // 移動微笑符號到指定頁面
    moveSmileToPage(index);

    isAnimation = true;

    // 動畫滾到選中頁面
    pageController
        ?.animateToPage(
          index,
          duration: Duration(milliseconds: 500),
          curve: Curves.fastOutSlowIn,
        )
        .then((value) {
          isAnimation = false;

          // 如果移動到該頻道，但該頻道沒有數據，則自動下拉刷新
          if (channelProviders[index].items.isEmpty) {
            channelProviders[index].refreshController.requestRefresh();
          }
        });

    notifyListeners();
  }

  // 移動微笑符號到指定頁面
  void moveSmileToPage(int index) {
    // 防呆: 動畫滾動中
    if (isAnimation) return;

    double offset = 0;

    // 每次皆重新計算各頻道標題所佔用的寬度，因為選中的頻道文字會被放大
    calculateAllChannelsTitleWidth(index);

    // 計算偏移量
    for (var i = 0; i < channelItems.length; i++) {
      if (i == index) {
        offset += 0.5 * channelItemWidth[i];
        break;
      } else {
        offset += channelItemWidth[i];
      }
    }

    // 微笑符號寬 16
    offset -= index == channelItems.length - 1 ? 0 : 8;

    smileOffset = offset;
    channelIndex = index;

    notifyListeners();
  }

  // 計算: 各頻道標題所佔用的寬度
  void calculateAllChannelsTitleWidth(int targetPageIndex) {
    channelItemWidth.clear();
    for (var i = 0; i < channelItems.length; i++) {
      TextStyle style = i == targetPageIndex ? inter600_18 : inter400_14_50;

      Size textSize = channelItems[i].column_type_name.size(style);

      channelItemWidth.add(12 + textSize.width + 12);
    }
  }

  // 點擊: 左上 Logo
  void didPressedLogo(BuildContext context) {
    print('didPressedLogo');
    // print(homeChannelItems.length);
    // print(homeChannelItems.first.column_type_id);
    // print(homeChannelItems.first.column_type_name);

    // channelProviders.clear();
    // for (int i = 0; i < homeChannelItems.length; i++) {
    //   channelProviders.add(
    //     HomeChannelProvider(i, homeChannelItems[i].column_type_id),
    //   );
    // }

    // channelItems = homeChannelItems;
    // notifyListeners();
  }

  // 點擊: 最近一次的觀影紀錄
  void didPressedWatchHistory(WatchHistoryModel item) {
    Get.to(
      ChangeNotifierProvider(
        create: (context) => MediaDetailProvider(
          theaterId: item.theaterId,
          initialIndex: item.chapterId,
        ),
        child: MediaDetailPage(),
      ),
    )?.then((_) {
      loadWatchedHistory();
    });
  }

  // 點擊: 關閉最近看過的劇集
  void didPressedCoseWatchedView() {
    isDisplayWatchedView = false;
    notifyListeners();
  }
}
