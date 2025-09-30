import 'package:dashflix/root/short/media_detail/media_detail_page.dart';
import 'package:dashflix/root/short/media_detail/media_detail_provider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

class MyListProvider extends ChangeNotifier {
  List<int> items = [];

  MyListProvider() {
    loadData();
  }

  //
  void loadData() async {
    //
    for (var i = 0; i < 11; i++) {
      items.add(i);
    }
  }

  // 點擊: 劇集
  void didPressedAt(int index) {
    Get.to(
      ChangeNotifierProvider(
        create: (context) => MediaDetailProvider(),
        child: ShortDetailPage(),
      ),
    );
  }
}
