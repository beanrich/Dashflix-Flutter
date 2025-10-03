class WatchAdvertisementRewardModel {
  int counts = 0;

  WatchAdvertisementRewardModel();
  WatchAdvertisementRewardModel.fromJson(Map<String, dynamic> map) {
    counts = map['counts'] ?? 0;
  }
}
