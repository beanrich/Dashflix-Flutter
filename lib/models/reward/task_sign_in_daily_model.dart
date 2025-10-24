class TaskSignInDailyModel {
  int activity_value = 0;
  int activity_value_id = 0;
  int award = 0;
  int daily_pass = 0;
  int award_claimed = 0;
  String activity_value_title = '';
  int sign_status = 0;
  int ad_award_claimed = 0; // 0: 未完成, 1: 已领取
  int ad_award = 0;
  int ad_daily_pass = 0;

  TaskSignInDailyModel();
  TaskSignInDailyModel.fromJson(Map<String, dynamic> map) {
    activity_value = map['activity_value'] ?? 0;
    activity_value_id = map['activity_value_id'] ?? 0;
    award = map['award'] ?? 0;
    daily_pass = map['daily_pass'] ?? 0;
    award_claimed = map['award_claimed'] ?? 0;
    activity_value_title = map['activity_value_title'] ?? '';
    sign_status = map['sign_status'] ?? 0;
    ad_award_claimed = map['ad_award_claimed'] ?? 0;
    ad_award = map['ad_award'] ?? 0;
    ad_daily_pass = map['ad_daily_pass'] ?? 0;
  }
}
