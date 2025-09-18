import 'package:dashflix/models/api_base_model.dart';
import 'package:dashflix/models/api_device_login_model.dart';
import 'package:dashflix/models/api_update_model.dart';
import 'package:dashflix/models/episode_model.dart';
import 'package:dashflix/models/theater_detail_model.dart';
import 'package:dashflix/models/user_info_model.dart';
import 'package:dashflix/models/news_model.dart';
import 'package:dashflix/apis/base.dart';
import 'package:logger/web.dart';

// 設備登錄
Future<LoginModel?> doDeviceLogin() async {
  return await post('/user/deviceLogin').then((value) {
    try {
      var item = APIBaseModel.fromJson(value, model: LoginModel);

      // 成功後，本地保存 uid 和 session，用於後續調接口時使用
      if (item.code == 200) {
        API_UID = item.data.uid;
        API_SESSION = item.data.session;
        return item.data;
      } else {
        return null;
      }
    } catch (e) {
      Logger().e(e.toString());
      return null;
    }
  });
}

// 操作: 蘋果登錄
Future doAppleLogin({
  required String openId,
  required String email,
  required String name,
  required String authorizationCode,
  required String identityToken,
}) async {
  return await post(
    '/user/appleLogin',
    body: {
      'openId': openId,
      'email': email,
      'name': name,
      'authorizationCode': authorizationCode,
      'identityToken': identityToken,
    },
  ).then((value) {
    try {
      var item = APIBaseModel.fromJson(value, model: LoginModel);

      return item.code == 200 ? item.data : null;
    } catch (e) {
      Logger().e(e.toString());
      return null;
    }
  });
}

// 操作: 谷歌登錄
Future<LoginModel?> doGoogleLogin({
  required String openId,
  required String email,
  required String avatar,
  required String name,
}) async {
  return await post(
    '/user/googleLogin',
    body: {'openId': openId, 'email': email, 'avatar': avatar, 'name': name},
  ).then((value) {
    try {
      var item = APIBaseModel.fromJson(value, model: LoginModel);

      return item.code == 200 ? item.data : null;
    } catch (e) {
      Logger().e(e.toString());
      return null;
    }
  });
}

// 操作: 臉書登錄
Future doFacebookLogin(Map<String, String> body) async {
  //
  /*
  @"email":SAFE_STRING(self.email),
              @"headimgurl":SAFE_STRING(self.headimgurl),
              @"nickname":SAFE_STRING(self.nickname),
              @"openid":SAFE_STRING(self.openid),
              @"unionid":SAFE_STRING(self.unionid),
              @"openId":SAFE_STRING(self.openId),
              @"avatarUrl":SAFE_STRING(self.avatarUrl)
  */
}

// 驗證: 獲取最新版本訊息
Future<APIUpdateModel?> getLatestVersion() async {
  return await post('/app/checkUpdateV2').then((value) {
    try {
      var item = APIBaseModel.fromJson(value, model: APIUpdateModel);

      return item.code == 200 ? item.data : null;
    } catch (e) {
      Logger().e(e.toString());
      return null;
    }
  });
}

// 操作: 蘋果支付
Future doApplePay() async {
  // /pay/handleApplePay
}

// 查詢: 支付列表
Future getPaymentList() async {
  // /order/getPaymentList
}

// 獲取: 用戶訊息
Future<UserInfoModel?> loadUserInfo() async {
  // /order/getPaymentList
  return await post('/user/userBase').then((value) {
    try {
      var item = APIBaseModel.fromJson(value, model: UserInfoModel);

      if (item.code == 200) {
        UserInfoModel user = item.data;
        print(user.createTime);
      }

      return item.code == 200 ? item.data : null;
    } catch (e) {
      Logger().e(e.toString());
      return null;
    }
  });
}

// 操作: 登出
Future<LoginModel?> doLogout() async {
  return await post('/user/logout').then((value) {
    try {
      var item = APIBaseModel.fromJson(value, model: LoginModel);

      return item.code == 200 ? item.data : null;
    } catch (e) {
      Logger().e(e.toString());
      return null;
    }
  });
}

//
// 操作: 首頁劇集列表
Future<List<EpisodeModel>?> loadHomeList() async {
  return await post('/column/zoneColumnListNew', body: {'zone_type': '1'}).then(
    (value) {
      try {
        var item = APIBaseModel.fromJson(value, model: EpisodeModel);

        return item.code == 200 ? item.data : null;
      } catch (e) {
        Logger().e(e.toString());
        return null;
      }
    },
  );
}

//
// 操作: 劇集詳情
Future<TheaterDetailModel?> loadTheaterDetail(String tid) async {
  return await post(
    '/theater/theaterDetailNew',
    body: {'theater_id': tid},
  ).then((value) {
    try {
      var item = APIBaseModel.fromJson(value, model: TheaterDetailModel);

      TheaterDetailModel o = item.data;
      for (var c in o.chapter_list) {
        if (c.video_url.length > 0) print(c.video_url);
        // if (c.video_hls_url.length > 0) print(c.video_hls_url);
      }

      return item.code == 200 ? item.data : null;
    } catch (e) {
      Logger().e(e.toString());
      return null;
    }
  });
}

// 操作: 收藏/取消收藏劇集
Future<UserInfoModel?> doCollectEpisodes({
  bool isCollect = true,
  String theaterId = '',
}) async {
  String path = '';

  path = isCollect ? '/theater/toCollect' : '/theater/cancelCollect';

  return await post(path, body: {'theater_id': theaterId}).then((value) {
    try {
      return null;
      // var item = APIBaseModel.fromJson(value, UserInfoModel);

      // return item.code == 200 ? item.data : null;
    } catch (e) {
      Logger().e(e.toString());
      return null;
    }
  });
}

// 操作:
Future<NewsModel?> loadNews({String newsId = ''}) async {
  return await post('/news/newsDetail', body: {'news_id': newsId}).then((
    value,
  ) {
    try {
      var item = APIBaseModel.fromJson(value, model: NewsModel);

      return item.code == 200 ? item.data : null;
    } catch (e) {
      Logger().e(e.toString());
      return null;
    }
  });
}

/*
//


/activity/getAdRewardEp
/theater/subAdChapterBycfg
/theater/subChapterNew
/theater/subAdChapterNew
/theater/theaterDetailNew
/theater/toCollect
/theater/recordHistory
/app/popupV2
/app/overlayAD
/activity/SnsActivity
/column/columnTypeList
/ad/getShowAdConfigV2
/column/zoneColumnListNew
/column/columnTheaterList
/user/bindAppsflyer
/user/bindFcmRegistrationToken
/messages/announcement
/activity/getActivityInfo
/activity/sign
/activity/award
/activity/watchAd
/activity/extraCheckIn7
/theater/historyList
/theater/delHistory
/theater/collectList
/theater/cancelCollect
/order/getOrderMethodNew
/order/makeOrder
/pay/handleApplePay
/order/getVipClaim
/news/newsDetail
/order/getPaymentList
/order/getUnlockList
/order/getCoinList
/messages/messageList
/messages/markRead
/user/logout
/user/markRevoke
/deeplink/log
/user/deviceLogin
/app/checkUpdateV2
/user/facebookLogin
/user/googleLogin
/user/appleLogin
/user/userBase
*/
