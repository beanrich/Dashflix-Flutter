import 'package:dashflix/apis/api_interface.dart';
import 'package:dashflix/models/bonus_acquisition_history_model.dart';
import 'package:flutter/material.dart';

class BonusAcquisitionHistoryProvider extends ChangeNotifier {
  List<BonusAcquisitionHistoryModel> items = [];

  BonusAcquisitionHistoryProvider() {
    //
    loadData();
  }

  // 獲取: 數據
  void loadData() async {
    print('loadBonusAcquisitionHistory');
    await api.loadBonusAcquisitionHistory();
  }

  //
  void aaaa() async {
    await api.loadBonusAcquisitionHistory();
  }
}
