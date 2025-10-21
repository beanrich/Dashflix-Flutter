class LaunchAdvertisementModel {
  int id = 0;
  int status = 0;
  int dismiss_after = 0;
  int weight = 0;
  LaunchAdvertisementLanguageModel variants =
      LaunchAdvertisementLanguageModel();

  LaunchAdvertisementModel();
  LaunchAdvertisementModel.fromJson(Map<String, dynamic> map) {
    id = map['id'] ?? 0;
    status = map['status'] ?? 0;
    dismiss_after = map['dismiss_after'] ?? 0;
    weight = map['weight'] ?? 0;
    variants = LaunchAdvertisementLanguageModel.fromJson(map['variants'] ?? {});
  }
}

class LaunchAdvertisementLanguageModel {
  LaunchAdvertisementLanguageConfigModel CN =
      LaunchAdvertisementLanguageConfigModel();
  LaunchAdvertisementLanguageConfigModel EN =
      LaunchAdvertisementLanguageConfigModel();
  LaunchAdvertisementLanguageConfigModel TC =
      LaunchAdvertisementLanguageConfigModel();

  LaunchAdvertisementLanguageModel();
  LaunchAdvertisementLanguageModel.fromJson(Map<String, dynamic> map) {
    CN = LaunchAdvertisementLanguageConfigModel.fromJson(map['CN'] ?? {});
    EN = LaunchAdvertisementLanguageConfigModel.fromJson(map['EN'] ?? {});
    TC = LaunchAdvertisementLanguageConfigModel.fromJson(map['TC'] ?? {});
  }
}

class LaunchAdvertisementLanguageConfigModel {
  String image_url = '';
  String target_url = '';

  LaunchAdvertisementLanguageConfigModel();
  LaunchAdvertisementLanguageConfigModel.fromJson(Map<String, dynamic> map) {
    image_url = map['image_url'] ?? '';
    target_url = map['target_url'] ?? '';
  }
}
