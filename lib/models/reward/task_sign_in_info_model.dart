class TaskSignInInfoModel {
  int sign_days = 0;
  int sign_status = 0;
  int ad_award = 0;
  int ad_status = 0;

  TaskSignInInfoModel();
  TaskSignInInfoModel.fromJson(Map<String, dynamic> map) {
    sign_days = map['sign_days'] ?? 0;
    sign_status = map['sign_status'] ?? 0;
    ad_award = map['ad_award'] ?? 0;
    ad_status = map['ad_status'] ?? 0;
  }
}
