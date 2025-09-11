class UserInfoModel {
  int uid = 0;
  String account = '';
  String avatar = '';
  String nickname = '';
  String email = '';
  int coins = 0;
  int bouns = 0;
  int bonusExpireDays = 0;
  int expiringBonusCount = 0;
  String vipDate = '';
  int status = 0;
  int bindSocialAward = 0;
  int adCount = 0;
  int unReadMessageNums = 0;
  int linkTheaterId = 0;
  int isBindSocial = 0;
  int hasPayment = 0;
  int isSubscription = 0;
  int subscriptionEndTime = 0;
  int limitAdCount = 0;
  String createTime = '';
  int userType = 0;
  int userSvipExpireTime = 0;
  List<String> collect = [];

  //
  UserInfoModel.fromJson(Map<String, dynamic> map) {
    uid = map['uid'] ?? 0;
    account = map['account'] ?? '';
    avatar = map['avatar'] ?? '';
    nickname = map['nickname'] ?? '';
    email = map['email'] ?? '';
    coins = map['coins'] ?? 0;
    bouns = map['bouns'] ?? 0;
    bonusExpireDays = map['bonusExpireDays'] ?? 0;
    expiringBonusCount = map['expiringBonusCount'] ?? 0;
    vipDate = map['vip_date'] ?? '';
    status = map['status'] ?? 0;
    bindSocialAward = map['bind_social_award'] ?? 0;
    adCount = map['ad_count'] ?? 0;
    unReadMessageNums = map['unReadMessageNums'] ?? 0;
    linkTheaterId = map['link_theater_id'] ?? 0;
    isBindSocial = map['isBindSocial'] ?? 0;
    hasPayment = map['hasPayment'] ?? 0;
    isSubscription = map['is_subscription'] ?? 0;
    subscriptionEndTime = map['subscription_end_time'] ?? 0;
    limitAdCount = map['limit_ad_count'] ?? 0;
    createTime = map['create_time'] ?? '';
    userType = map['user_type'] ?? 0;
    userSvipExpireTime = map['user_svip_expire_time'] ?? 0;

    var data = map['collect'] ?? [];
    for (var datum in data) {
      collect.add(datum);
    }
  }
}
