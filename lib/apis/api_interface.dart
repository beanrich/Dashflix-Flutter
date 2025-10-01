import 'package:dashflix/models/api_base_model.dart';
import 'package:dashflix/models/api_device_login_model.dart';
import 'package:dashflix/models/api_update_model.dart';
import 'package:dashflix/models/bonus_acquisition_history_model.dart';
import 'package:dashflix/models/episode_model.dart';
import 'package:dashflix/models/theater_detail_model.dart';
import 'package:dashflix/models/news_model.dart';
import 'package:dashflix/apis/api_base.dart';
import 'package:dashflix/models/user_provider.dart';
import 'package:logger/web.dart';

var api = Api();

class Api {
  // 設備登錄
  Future<LoginModel> doDeviceLogin() async {
    return await post('/user/deviceLogin', model: LoginModel).then((item) {
      try {
        // 成功後，本地保存 uid 和 session，用於後續調接口時使用
        if (item.code == 200) {
          API_UID = item.loginModel.uid;
          API_SESSION = item.loginModel.session;
          return item.loginModel;
        } else {
          return LoginModel();
        }
      } catch (e) {
        Logger().e(e.toString());
        return LoginModel();
      }
    });
  }

  // 操作: 蘋果登錄
  Future<LoginModel?> doAppleLogin({
    required String openId,
    required String email,
    required String name,
    required String authorizationCode,
    required String identityToken,
  }) async {
    return (await post(
      '/user/appleLogin',
      body: {
        'openId': openId,
        'email': email,
        'name': name,
        'authorizationCode': authorizationCode,
        'identityToken': identityToken,
      },
      model: LoginModel,
    )).loginModel;
  }

  // 操作: 谷歌登錄
  Future<LoginModel> doGoogleLogin({
    required String openId,
    required String email,
    required String avatar,
    required String name,
  }) async {
    return (await post(
      '/user/googleLogin',
      body: {'openId': openId, 'email': email, 'avatar': avatar, 'name': name},
      model: LoginModel,
    )).loginModel;
  }

  // 操作: 臉書登錄
  Future<LoginModel?> doFacebookLogin(Map<String, String> body) async {
    Map<String, dynamic> body = {
      'email': 'email',
      'headimgurl': 'headimgurl',
      'nickname': 'nickname',
      'openid': 'openid',
      'unionid': 'unionid',
      'openId': 'openId',
      'avatarUrl': 'avatarUrl',
    };

    return (await post(
      '/user/facebookLogin',
      body: body,
      model: LoginModel,
    )).loginModel;
  }

  // 驗證: 獲取最新版本訊息
  Future<APIUpdateModel> getLatestVersion() async {
    return (await post(
      '/app/checkUpdateV2',
      model: APIUpdateModel,
    )).upgradeModel;
  }

  // // 操作: 蘋果支付
  // Future doApplePay() async {
  //   // /pay/handleApplePay
  // }

  // // 查詢: 支付列表
  // Future getPaymentList() async {
  //   // /order/getPaymentList
  // }

  // 獲取: 用戶訊息
  Future<UserProvider> loadUserInformation() async {
    return (await post('/user/userBase', model: UserProvider)).userModel;
  }

  // 操作: 登出
  Future<LoginModel> doLogout() async {
    return await post('/user/logout').then((item) {
      // var item = BasicModel.fromJson(value, model: LoginModel);

      // 成功後，本地保存 uid 和 session，用於後續調接口時使用
      if (item.code == 200) {
        API_UID = item.loginModel.uid;
        API_SESSION = item.loginModel.session;
        return item.loginModel;
      } else {
        return LoginModel();
      }
    });
  }

  // 操作: 刪除帳號
  Future doDeleteAccount() async {
    return await post('/user/markRevoke');
  }

  // 獲取: 廣告列表
  Future loadAdvertisementList() async {
    return await post('/ad/getShowAdConfigV2');
  }

  // 獲取: 待驗證
  Future loadHomeChannelList() async {
    return await post('/column/zoneColumnListNew', body: {'zone_type': '1'});
  }

  // 獲取: 待驗證
  Future loadHomeChannelList2() async {
    return await post('/column/columnTypeList', body: {'columnTypePid': '1'});
  }

  // 獲取: 待驗證
  Future loadHomeChannelList3() async {
    return await post(
      '/column/columnTheaterList',
      body: {'columnTypePid': '1'},
    );
  }

  //
  // 操作: 首頁劇集列表
  Future<List<EpisodeModel>?> loadHomeList() async {
    return await post(
      '/column/zoneColumnListNew',
      body: {'zone_type': '1'},
    ).then((item) {
      // try {
      //   // var item = BasicModel.fromJson(value, model: EpisodeModel);

      //   return item.code == 200 ? item.data : null;
      // } catch (e) {
      //   Logger().e(e.toString());
      //   return null;
      // }
    });
  }

  //
  // 操作: 劇集詳情
  Future<TheaterDetailModel?> loadTheaterDetail(String tid) async {
    return await post(
      '/theater/theaterDetailNew',
      body: {'theater_id': tid},
    ).then((item) {
      // try {
      //   // var item = BasicModel.fromJson(value, model: TheaterDetailModel);

      //   TheaterDetailModel o = item.data;
      //   for (var c in o.chapter_list) {
      //     if (c.video_url.length > 0) print(c.video_url);
      //     // if (c.video_hls_url.length > 0) print(c.video_hls_url);
      //   }

      //   return item.code == 200 ? item.data : null;
      // } catch (e) {
      //   Logger().e(e.toString());
      //   return null;
      // }
    });
  }

  // 操作: 收藏/取消收藏劇集
  Future<UserProvider?> doCollectEpisodes({
    bool isCollect = true,
    String theaterId = '',
  }) async {
    String path = isCollect ? '/theater/toCollect' : '/theater/cancelCollect';

    // return (await post(
    //   path,
    //   body: {'theater_id': theaterId},
    //   model: UserProvider,
    // )).data;
  }

  // 操作:
  Future<NewsModel> loadNews({String newsId = ''}) async {
    return (await post(
      '/news/newsDetail',
      body: {'news_id': newsId},
      model: NewsModel,
    )).newsModels;
  }

  // 獲取: 充值方式列表
  Future loadPaymentMethodList() async {
    return await post('/order/getOrderMethodNew');
  }

  // 獲取: 充值商品列表
  Future loadPaymentList() async {
    return await post('/order/getPaymentList');
  }

  // 獲取: 劇集解鎖紀錄
  Future loadEpisodeUnlockHistory() async {
    return await post('/order/getUnlockList');
  }

  // 獲取: 自動解鎖紀錄
  Future loadAutoUnlockHistory() async {
    return await post('/theater/collectList');
  }

  // 獲取: Bonus 獲取紀錄
  Future<List<BonusAcquisitionHistoryModel>>
  loadBonusAcquisitionHistory() async {
    return (await post(
      '/order/getCoinList',
      model: List<BonusAcquisitionHistoryModel>,
      isMap: false,
    )).bonusAcquisitionHistory;
  }

  // 獲取: 未完成
  Future loadOrderMethod() async {
    return await post('/order/getOrderMethodNew');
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
}
