import 'package:dashflix/apis/api_interface.dart';
import 'package:flutter/material.dart';

class EpisodeUnlockHistoryProvider extends ChangeNotifier {
  List<int> items = [];

  EpisodeUnlockHistoryProvider() {
    loadData();
  }

  // 獲取: 數據
  void loadData() async {
    await api.loadEpisodeUnlockHistory();
  }
}
