import 'package:dashflix/apis/api_interface.dart';
import 'package:dashflix/models/media_model.dart';
import 'package:dashflix/models/more_you_like_media_model.dart';
import 'package:dashflix/models/user_provider.dart';
import 'package:dashflix/root/short/media_detail/media_detail_page.dart';
import 'package:dashflix/root/short/media_detail/media_detail_provider.dart';
import 'package:dashflix/utils/extension/list.dart';
import 'package:dashflix/utils/service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:get/state_manager.dart';
import 'package:provider/provider.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SearchProvider extends ChangeNotifier {
  var textController = TextEditingController();
  var refreshController = RefreshController();

  String keyword = '';
  List<MoreYouLikeMediaModel> suggestItems = []; // 存放: 推薦搜索視頻
  List<MoreYouLikeMediaModel> searchItems = []; // 存放: 用戶搜索的視頻
  List<String> historyItems = [];

  late SharedPreferences shared;
  String KEY_SEARCH_KEYWORDS = '';

  //
  List get items => textController.text.isEmpty ? suggestItems : searchItems;

  //
  SearchProvider() {
    var uid = userReadProvider(globalContext).uid;
    KEY_SEARCH_KEYWORDS = 'KEY_SEARCH_KEYWORDS_$uid'; // 根據用戶 ID 保存搜索紀錄

    loadHistoryKeywords();
    loadSuggestMedia(1);
  }

  // 載入: 歷史搜索關鍵字
  void loadHistoryKeywords() async {
    shared = await SharedPreferences.getInstance();
    historyItems = shared.getStringList(KEY_SEARCH_KEYWORDS) ?? [];
  }

  // 加載視頻數據
  Future loadData(int pageIndex) async {
    var isSearch = textController.text.isNotEmpty;

    print(pageIndex);

    isSearch ? loadSearchMedia(pageIndex) : loadSuggestMedia(pageIndex);
  }

  // 載入: 推薦視頻
  Future loadSuggestMedia(int pageIndex) async {
    print('loadSuggestMedia');
    pageIndex > 1 ? SmartDialog.showLoading() : null;
    var items = await api.loadSearchRecommend(pageIndex: 1, pageSize: 50);
    pageIndex > 1 ? SmartDialog.dismiss() : null;

    //
    if (pageIndex == 1) {
      suggestItems = items;
    } else {
      suggestItems.addAll(items);
    }
    notifyListeners();
  }

  // 載入: 搜索視頻
  Future loadSearchMedia(int pageIndex) async {
    print('loadSearchMedia');
    pageIndex == 0 ? SmartDialog.showLoading() : null;
    var items = await api.doSearch(keyword, pageIndex: pageIndex);
    pageIndex == 0 ? SmartDialog.dismiss() : null;

    //
    if (pageIndex == 0) {
      searchItems = items;
    } else {
      searchItems.addAll(items);
    }
    notifyListeners();
  }

  // 下拉刷新
  void onRefresh() async {
    await loadData(1);
    endRefresh();
  }

  // 上拉加載
  void onLoading() async {
    await loadData(items.pageIndex());
    endRefresh();
  }

  // 結束刷新
  void endRefresh() {
    if (refreshController.isRefresh) refreshController.refreshCompleted();
    if (refreshController.isLoading) refreshController.loadComplete();
  }

  // 已改變搜索文字
  void didChangedKeyword(String text) async {
    keyword = text;
    refreshController.requestRefresh();

    // 最大數量 10
    if (historyItems.length >= 10) {
      historyItems.removeLast();
    }

    // 如果曾經搜索過，就將其刪除
    for (int i = 0; i < historyItems.length; i++) {
      if (historyItems[i] == text) {
        historyItems.removeAt(i);
        break;
      }
    }

    // 本地保存
    historyItems.insert(0, text);
    shared.setStringList(KEY_SEARCH_KEYWORDS, historyItems);
    notifyListeners();
  }

  // 點擊: 搜索按鈕
  void didPressedSearch() {
    print('didPressedSearch');
  }

  // 點擊: 清除搜索詞
  void didPressedClear() {
    textController.clear();
    searchItems.clear();
    notifyListeners();
  }

  // 點擊: 歷史搜索詞
  void didPressedHistorKeyword(String text) {
    textController.text = text;
    notifyListeners();
    didChangedKeyword(text);
  }

  // 點擊: 刪除歷史詞
  void didPressedDeleteHistory(String text) {
    for (int i = 0; i < historyItems.length; i++) {
      if (historyItems[i] == text) {
        historyItems.removeAt(i);
        shared.setStringList(KEY_SEARCH_KEYWORDS, historyItems);
        notifyListeners();
        break;
      }
    }
  }

  // 點擊: 搜索結果
  void didPressedMedia(MoreYouLikeMediaModel item) {
    Get.to(
      ChangeNotifierProvider(
        create: (context) => MediaDetailProvider(
          // theaterId: 1030,
          theaterId: item.theater_id,
          // initialIndex: item.category_id,
        ),
        child: MediaDetailPage(),
      ),
    );
  }
}
