import 'package:dashflix/apis/api_interface.dart';
import 'package:dashflix/models/media_model.dart';
import 'package:dashflix/models/more_you_like_media_model.dart';
import 'package:dashflix/root/short/media_detail/media_detail_page.dart';
import 'package:dashflix/root/short/media_detail/media_detail_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:get/state_manager.dart';
import 'package:provider/provider.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class SearchProvider extends ChangeNotifier {
  var textController = TextEditingController();
  var refreshController = RefreshController();

  String keyword = '';
  List<MoreYouLikeMediaModel> items = [];

  //
  SearchProvider() {
    // loadData();
    // textController.
  }

  //
  Future loadData(int pageIndex) async {
    pageIndex == 0 ? SmartDialog.showLoading() : null;
    var items = await api.doSearch(keyword, pageIndex: pageIndex);
    pageIndex == 0 ? SmartDialog.dismiss() : null;

    if (pageIndex == 0) {
      this.items = items;
    } else {
      this.items.addAll(items);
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
    int pageIndex = (items.length / 10).toInt();
    await loadData(pageIndex);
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

    // await loadData(1);

    // notifyListeners();
  }

  // 點擊: 搜索按鈕
  void didPressedSearch() {
    print('didPressedSearch');
  }

  // 點擊: 搜索結果
  void didPressedMedia(MoreYouLikeMediaModel item) {
    Get.to(
      ChangeNotifierProvider(
        create: (context) => MediaDetailProvider(
          theaterId: item.theater_id,
          // initialIndex: item.category_id,
        ),
        child: MediaDetailPage(),
      ),
    );
  }
}
