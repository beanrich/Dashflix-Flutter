import 'package:dashflix/root/short/media_detail/media_detail_page.dart';
import 'package:dashflix/root/short/media_detail/media_detail_provider.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/utils.dart';
import 'package:provider/provider.dart';

class ShortProvider extends ChangeNotifier {
  List<int> items = [];
  String mediaUrl = '';

  ShortProvider() {
    // 假數據
    for (var i = 0; i < 10; i++) {
      items.add(i);
    }
    mediaUrl =
        'https://cdn-aws9.spicychiliti.com/hls/od/1100/1/1.m3u8?Expires=1758895602&Signature=R6oJtb2j2oALUH21~-pqQazz33dJvCkbJYWuesdVLfQ-9Z-96HLgc3kwqvxkJHkZzBVnejsCRBJZq701pa5j2OJfSHpvaJbW1jHEtayRQaeP040ka6oXBLgu7ih34YNnn-JPtUrPg5K-QhApPt0TukI7lu2yCa2qdcnEJ-n9xo1reTE8Gwl1T5TPRZWYRy9sSGtfxCQ4FZj~CmN2ja2p90-cv7qWGwudkT0NoOPI0Ft1cmpFdjWPdm1IiXhlt0PxSXKZb4o13okwexp0Zo~DBX5aRZOW2bE4fOwh9wHnNka-6BJvaKU~fcr5BDjyxsBdy031nZAJ7bS9Mir9g4AyZg__&Key-Pair-Id=K38WH8GB1IPOGO';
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
        child: ShortDetailPage(),
      ),
    );
  }
}
