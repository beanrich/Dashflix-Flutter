import 'package:dashflix/apis/api_interface.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

//
UserProvider userWatchProvider(BuildContext context) =>
    context.watch<UserProvider>();
UserProvider userReadProvider(BuildContext context) =>
    context.read<UserProvider>();

//
class UserProvider extends ChangeNotifier {
  // 服務器變量
  String uid = '';
  String account = '';
  String avatar = '';
  String nickname = '';
  String email = '';
  int isBindSocial = 0; // 0/1: (沒有/有)綁定三方登錄
  int hasPayment = 0;
  List<int> collect = [];
  int coins = 0;
  int bonus = 0;
  String vip_date = '';
  int status = 0;
  int ad_count = 0;
  int limit_ad_count = 0;
  int link_theater_id = 0;
  int unReadMessageNums = 0;

  // 用戶類型:
  // 0: 無
  // 1. 特殊通行證
  // 2. 周訂閱特權
  // 3. 年訂閱特權
  // 4. 月訂閱特權
  // 5. 一天特權
  // 6. 三天特權
  int user_type = 0;

  int is_subscription = 0; // 是否為訂閱中 0: 否 1: 是
  int user_svip_expire_time = 0; // 到期日
  int subscription_end_time = 0; // 棄用
  String create_time = '';
  int bonusExpireDays = 0;
  int expiringBonusCount = 0;

  // 本地變量
  bool get isVisitor => isBindSocial == 0; // 0/1: 遊客/非遊客

  //
  UserProvider();
  UserProvider.fromJson(Map<String, dynamic> map) {
    dynamic data;

    //
    data = map['uid'];
    if (data is String) {
      uid = data;
    } else if (data is int) {
      uid = data.toString();
    } else {
      uid = '';
    }

    account = map['account'] ?? '';
    avatar = map['avatar'] ?? '';
    nickname = map['nickname'] ?? '';
    email = map['email'] ?? '';
    isBindSocial = map['isBindSocial'] ?? 0;
    hasPayment = map['hasPayment'] ?? 0;

    //
    data = map['collect'] ?? [];
    for (var datum in data) {
      collect.add(datum);
    }

    coins = map['coins'] ?? 0;
    bonus = map['bouns'] ?? 0;
    vip_date = map['vip_date'] ?? '';
    status = map['status'] ?? 0;
    ad_count = map['ad_count'] ?? 0;
    limit_ad_count = map['limit_ad_count'] ?? 0;
    link_theater_id = map['link_theater_id'] ?? 0;
    unReadMessageNums = map['unReadMessageNums'] ?? 0;
    user_type = map['user_type'] ?? 0;
    is_subscription = map['is_subscription'] ?? 0;
    user_svip_expire_time = map['user_svip_expire_time'] ?? 0;
    subscription_end_time = map['subscription_end_time'] ?? 0;
    create_time = map['create_time'] ?? '';
    bonusExpireDays = map['bonusExpireDays'] ?? 0;
    expiringBonusCount = map['expiringBonusCount'] ?? 0;
  }

  // 操作: 設備登錄
  Future doDeviceLogin() async {
    var item = await api.doDeviceLogin();
    uid = item.uid;
    isBindSocial = item.isBindSocial;
    await updateUserInformation();
  }

  // 操作: 谷歌登入
  Future<bool> doGoogleLogin({
    required String openId,
    required String email,
    required String avatar,
    required String name,
  }) async {
    var item = await api.doGoogleLogin(
      openId: openId,
      email: email,
      avatar: avatar,
      name: name,
    );
    if (item != null) {
      isBindSocial = item.isBindSocial;
      await updateUserInformation();
      return Future.value(true);
    }
    return Future.value(false);
  }

  // 操作: 蘋果登入
  Future<bool> doAppleSignIn({
    required String openId,
    required String email,
    required String name,
    required String authorizationCode,
    required String identityToken,
  }) async {
    var item = await api.doAppleLogin(
      openId: openId,
      email: email,
      name: name,
      authorizationCode: authorizationCode,
      identityToken: identityToken,
    );

    if (item != null) {
      isBindSocial = item.isBindSocial;
      await updateUserInformation();
    }

    return Future.value(item != null);
  }

  // 操作: 臉書登入
  Future<bool> doFacebookSignIn({
    required String openId,
    required String email,
    required String name,
    required String avatarUrl,
  }) async {
    var item = await api.doFacebookLogin({
      'openId': openId,
      'email': email,
      'name': name,
      'avatarUrl': avatarUrl,
    });

    if (item != null) {
      isBindSocial = item.isBindSocial;
      await updateUserInformation();
    }

    return Future.value(item != null);
  }

  // 操作: 登出
  Future doLogout() async {
    await api.doLogout();
    isBindSocial = 0;
    updateUserInformation();
    notifyListeners();
    return Future.value();
  }

  // 更新: 用戶訊息
  Future updateUserInformation() async {
    var item = await api.loadUserInformation();
    // if (item == null) {
    //   print('發生例外: loadUserInformation 返回空');
    //   return;
    // }

    //
    uid = item.uid;
    account = item.account;
    avatar = item.avatar;
    nickname = item.nickname;
    email = item.email;
    // isBindSocial = item.isBindSocial; // 不處理
    hasPayment = item.hasPayment;
    collect = item.collect;
    coins = item.coins;
    bonus = item.bonus;
    vip_date = item.vip_date;
    status = item.status;
    ad_count = item.ad_count;
    limit_ad_count = item.limit_ad_count;
    link_theater_id = item.link_theater_id;
    unReadMessageNums = item.unReadMessageNums;
    user_type = item.user_type;
    is_subscription = item.is_subscription;
    user_svip_expire_time = item.user_svip_expire_time;
    subscription_end_time = item.subscription_end_time;
    create_time = item.create_time;
    bonusExpireDays = item.bonusExpireDays;
    expiringBonusCount = item.expiringBonusCount;

    print('更新用戶訊息');
    print('uid = $uid');
    print('nickname = $nickname');
    print('is_subscription = $is_subscription');
    print('user_type = $user_type');
    print('user_svip_expire_time = $user_svip_expire_time');

    notifyListeners();
  }
}
