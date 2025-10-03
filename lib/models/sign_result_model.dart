/// 簽到結果模型
class SignResultModel {
  SignData? data;

  SignResultModel({this.data});

  factory SignResultModel.fromJson(Map<String, dynamic> json) {
    return SignResultModel(
      data: json['data'] != null ? SignData.fromJson(json['data']) : null,
    );
  }
}

/// 簽到數據
class SignData {
  int? signDays;
  int? awardNum;
  int? tomorrowAward;
  int? expireTime;

  SignData({this.signDays, this.awardNum, this.tomorrowAward, this.expireTime});

  factory SignData.fromJson(Map<String, dynamic> json) {
    return SignData(
      signDays: json['sign_days'],
      awardNum: json['award_num'],
      tomorrowAward: json['tomorrow_award'],
      expireTime: json['expire_time'],
    );
  }
}
