import 'package:dashflix/models/advertisement/google_ad_config_model.dart';

class AdvertisementConfigModel {
  AdvertisementResetConfigModel reset_config = AdvertisementResetConfigModel();
  List<GoogleAdConfigModel> ad_list = [];

  AdvertisementConfigModel();
  AdvertisementConfigModel.fromJson(Map<String, dynamic> map) {
    reset_config = AdvertisementResetConfigModel.fromJson(
      map['reset_config'] ?? {},
    );

    var data = map['ad_list'] ?? [];
    for (var datum in data) {
      ad_list.add(GoogleAdConfigModel.fromJson(datum));
    }
  }
}

class AdvertisementResetConfigModel {
  int max_repeat = 0;
  int mid_duration = 0;
  int high_duration = 0;
  int reset_duration = 0;
  int skip_pre_ad_duration = 0;

  AdvertisementResetConfigModel();
  AdvertisementResetConfigModel.fromJson(Map<String, dynamic> map) {
    max_repeat = map['max_repeat'] ?? 0;
    mid_duration = map['mid_duration'] ?? 0;
    high_duration = map['high_duration'] ?? 0;
    reset_duration = map['reset_duration'] ?? 0;
    skip_pre_ad_duration = map['skip_pre_ad_duration'] ?? 0;
  }
}
