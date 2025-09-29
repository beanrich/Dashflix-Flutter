import 'package:dashflix/apis/api_interface.dart';
import 'package:flutter/material.dart';

class TopUpHistoryProvider extends ChangeNotifier {
  List<int> items = [];

  TopUpHistoryProvider() {
    loadData();
  }

  // 加載: 數據
  void loadData({int pageIndex = 1}) async {
    await api.loadPaymentList();
  }
}
