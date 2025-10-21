class GoogleAdConfigModel {
  String platform = '';
  String ad_id_ios = '';
  String ad_id_android = '';
  int rank = 0;
  int sort = 0;

  GoogleAdConfigModel();
  GoogleAdConfigModel.fromJson(Map<String, dynamic> map) {
    platform = map['platform'] ?? '';
    ad_id_ios = map['ad_id_ios'] ?? '';
    ad_id_android = map['ad_id_android'] ?? '';
    rank = map['rank'] ?? 0;
    sort = map['sort'] ?? 0;
  }
}
