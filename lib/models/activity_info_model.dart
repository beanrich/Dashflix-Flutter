/// 活動資訊模型
class ActivityInfoModel {
  int? coins;
  List<ActivityInfo>? info;

  ActivityInfoModel({this.coins, this.info});

  factory ActivityInfoModel.fromJson(Map<String, dynamic> json) {
    return ActivityInfoModel(
      coins: json['coins'],
      info: json['info'] != null
          ? (json['info'] as List)
                .map((item) => ActivityInfo.fromJson(item))
                .toList()
          : null,
    );
  }
}

/// 單個活動資訊
class ActivityInfo {
  int? activityId;
  String? activityName;
  dynamic activityInfo; // 可能是不同結構，根據 activityId 解析

  ActivityInfo({this.activityId, this.activityName, this.activityInfo});

  factory ActivityInfo.fromJson(Map<String, dynamic> json) {
    return ActivityInfo(
      activityId: json['activity_id'],
      activityName: json['activity_name'],
      activityInfo: json['activity_info'],
    );
  }
}
