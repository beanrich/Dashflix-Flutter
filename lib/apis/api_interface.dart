import 'dart:io';

import 'package:dashflix/models/activity_info_model.dart';
import 'package:dashflix/models/advertisement/advertisement_config_model.dart';
import 'package:dashflix/models/advertisement/advertisement_launch_model.dart';
import 'package:dashflix/models/basic_model.dart';
import 'package:dashflix/models/config_model.dart';
import 'package:dashflix/models/home_channel_media_model.dart';
import 'package:dashflix/models/home_channel_model.dart';
import 'package:dashflix/models/login_model.dart';
import 'package:dashflix/models/media_chapter_model.dart';
import 'package:dashflix/models/search_hint_text_model.dart';
import 'package:dashflix/models/short_media_model.dart';
import 'package:dashflix/models/update_model.dart';
import 'package:dashflix/models/bonus_acquisition_history_model.dart';
import 'package:dashflix/models/collect_model.dart';
import 'package:dashflix/models/media_detail_model.dart';
import 'package:dashflix/models/media_model.dart';
import 'package:dashflix/models/more_you_like_media_model.dart';
import 'package:dashflix/models/order_model.dart';
import 'package:dashflix/models/payment_history_model.dart';
import 'package:dashflix/models/subscription_package_model.dart';
import 'package:dashflix/models/watch_advertisement_reward_model.dart';
import 'package:dashflix/models/sign_result_model.dart';
import 'package:dashflix/models/news_model.dart';
import 'package:dashflix/apis/api_base.dart';
import 'package:dashflix/models/user_provider.dart';
import 'package:dashflix/models/watch_history_model.dart';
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
  Future<LoginModel?> doFacebookLogin(Map<String, dynamic> body) async {
    return (await post(
      '/user/facebookLogin',
      body: body,
      model: LoginModel,
    )).loginModel;
  }

  // 獲取: 最新版本訊息
  Future<UpdateModel> getLatestVersion() async {
    return (await post('/app/checkUpdateV2', model: UpdateModel)).upgradeModel;
  }

  // 獲取: 首頁公告
  Future loadAnnouncement() async {
    return await post('/messages/announcement');
  }

  // 獲取: 用戶訊息
  Future<UserProvider> loadUserInformation() async {
    return (await post('/user/userBase', model: UserProvider)).userModel;
  }

  // 操作: 登出
  Future<LoginModel> doLogout() async {
    return await post('/user/logout').then((item) {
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
    await post('/user/markRevoke');
    API_UID = '';
  }

  // 獲取: 系統配置
  Future<ConfigModel> loadConfig() async {
    return (await post('/app/getConfigs', model: ConfigModel)).config;
  }

  // 獲取: 廣告列表
  Future loadAdvertisementList() async {
    return await post('/ad/getShowAdConfigV2');
  }

  // 獲取: 首頁頻道列表
  Future<List<HomeChannelModel>> loadHomeChannelList() async {
    return (await post(
      // '/column/zoneColumnListV2',
      '/column/columnTypeList',
      model: List<HomeChannelModel>,
    )).channelItems;
  }

  // 獲取: 首頁頻道視頻列表
  Future<List<HomeChannelMediaModel>> loadHomeMediaList({
    required int channelId,
  }) async {
    return (await post(
      '/column/columnTheaterList',
      body: {'columnTypeId': channelId},
      model: List<HomeChannelMediaModel>,
    )).channelMediaItems;
  }

  // 獲取: 搜索提示詞
  Future<List<SearchHintTextModel>> loadSearchHintText() async {
    return (await post(
      '/theater/categories',
      model: List<SearchHintTextModel>,
    )).searchHintItems;
  }

  // 搜索: 推薦
  Future<List<MoreYouLikeMediaModel>> loadSearchRecommend({
    int pageIndex = 1,
    int pageSize = 10,
  }) async {
    return (await post(
      '/theater/recommended/search',
      model: List<MoreYouLikeMediaModel>,
      body: {'page': pageIndex, 'pageSize': pageSize},
    )).moreYouLikeItems;
  }

  // 搜索: 劇集
  Future<List<MoreYouLikeMediaModel>> doSearch(
    String keyword, {
    int pageIndex = 1,
    int pageSize = 10,
  }) async {
    return (await post(
      '/theater/search',
      body: {'keyword': keyword, 'page': pageIndex, 'pageSize': pageSize},
      model: List<MoreYouLikeMediaModel>,
    )).moreYouLikeItems;
  }

  // 獲取: 短視頻列表
  Future<List<ShortMediaModel>> loadShortMedias() async {
    return (await post(
      '/column/columnShortsTheaterList',
      model: List<ShortMediaModel>,
    )).shortItems;
  }

  // 獲取: 劇集詳情
  Future<MediaDetailModel> loadMediaDetail(int theaterId) async {
    return (await post(
      '/theater/theaterDetail',
      body: {'theaterId': theaterId.toString()},
      model: MediaDetailModel,
    )).mediaDetail;
  }

  // 獲取視頻章節
  Future<List<MediaChapterModel>> loadMediaChapter(int theaterId) async {
    return (await post(
      '/theater/chapterList',
      body: {'theaterId': theaterId},
      model: List<MediaChapterModel>,
    )).chapterItems;
  }

  // 獲取: 最受歡迎視頻列表
  Future<List<MoreYouLikeMediaModel>> loadMostPopular() async {
    return (await post(
      '/theater/mostWatches',
      model: List<MoreYouLikeMediaModel>,
    )).moreYouLikeItems;
  }

  // 獲取: 觀看廣告可解鎖的章節數
  Future<int> loadWatchAdUnlockCount(int theater_id) async {
    return (await post(
      '/ad/getAdRewardEp',
      body: {'theater_id': theater_id.toString()},
      model: WatchAdvertisementRewardModel,
    )).adRewardModel.counts;
  }

  // 操作: 付費解鎖劇集裡的特定章節
  Future<bool> doPaymentUnlockChapter({
    required int theater_id,
    required int chapter_id,
  }) async {
    return (await post(
          '/theater/interaction/unlock',
          body: {
            'theaterId': theater_id,
            'chapterId': chapter_id,
            'unlockType': 1,
          },
        )).code ==
        200;
  }

  // 操作: 看廣告解鎖劇集裡的特定章節
  Future<bool> doWatchAdUnlockChapter({
    required int theater_id,
    required int chapter_id,
  }) async {
    var item = await post(
      '/theater/subAdChapterBycfg',
      body: {
        'theater_id': theater_id,
        'chapter_id': chapter_id,
        'video_type': 'pure',
      },
    );

    return Future.value(item.code == 200);
  }

  // 操作:
  Future<NewsModel> loadNews({String newsId = ''}) async {
    return (await post(
      '/news/newsDetail',
      body: {'news_id': newsId},
      model: NewsModel,
    )).newsModels;
  }

  // 新增: 觀影紀錄
  // sourceType: 1.视频详情 2.推荐视频
  void addWatchRecord({
    required int theaterID,
    required int chapterID,
    required String chapterTitle,
    required int duration,
    required String sourceType,
    required String keyWords,
    required String coverImg,
    required int lastChapter,
    required int currentChapter,
    required String theaterName,
  }) async {
    post(
      '/theater/interaction/watch',
      body: {
        'chapterId': chapterID,
        'theaterId': theaterID,
        'chapterTitle': chapterTitle,
        'duration': duration,
        'source_type': sourceType,
        'keyWords': keyWords,
        'coverImg': coverImg,
        'lastChapter': lastChapter,
        'currentChapter': currentChapter + 1,
        'theaterName': theaterName,
      },
    );
  }

  // 刪除: 觀影紀錄
  Future deleteWatchHistory(List<String> theaters) async {
    return await post('/theater/delHistory', body: {'ids': '10001, 10000'});
  }

  // 獲取: 觀影紀錄
  Future<List<WatchHistoryModel>> loadWatchHistory({
    required int pageIndex,
    int pageSize = 10,
  }) async {
    return (await post(
      '/theater/interaction/watch/history',
      body: {'pageNo': pageIndex, 'pageSize': pageSize},
      model: List<WatchHistoryModel>,
    )).watchHistory;
  }

  // 操作: 收藏/取消收藏 影集
  Future doCollect(
    bool isCollected, {
    int theater_id = 0,
    int chapter_id = 0,
    String chapterTitle = '',
    bool auto_unlock = false,
    required String theaterName,
    required String keyWords,
    required int currentChapter,
    required int lastChapter,
    required String coverImg,
  }) async {
    var path = isCollected
        ? '/theater/interaction/collect'
        : '/theater/interaction/uncollect';

    return await post(
      path,
      body: {
        'theaterId': theater_id.toString(),
        'chapterId': chapter_id.toString(),
        'chapterTitle': chapterTitle,
        'coverImg': coverImg,
        'theaterName': theaterName,
        'lastChapter': lastChapter,
        'keyWords': keyWords,
        'currentChapter': currentChapter + 1,
        'auto_unlock': auto_unlock.toString(),
      },
    );
  }

  // 獲取: 收藏的影集列表
  Future<List<CollectModel>> loadCollectHistory() async {
    return (await post(
      // '/theater/collectList',
      '/theater/interaction/collect/list',
      model: List<CollectModel>,
    )).collectItems;
  }

  // 獲取: 套餐列表
  Future<List<SubscriptionPackageModel>> loadPackages() async {
    return (await post(
      '/product/getProductList',
      // '/order/getOrderMethodNew',
      body: {'position': 'shop'},
      model: List<SubscriptionPackageModel>,
    )).subscriptionPackageItems;
  }

  // 獲取: 充值紀錄( 如果有傳入訂單號，則僅查詢該訂單；反之，查詢成功的訂單 )
  // status 訂單狀態
  //    0: 訂單創建失敗(三方)
  //    1: 等待支付
  //    2: 支付成功
  //    3: 支付失敗
  //    4: 已取消
  Future<List<PaymentHistoryModel>> loadRechargeHistory(
    int pageIndex, {
    String? orderNo,
  }) async {
    Map<String, dynamic> body = {'pageNo': pageIndex, 'pageSize': 10};
    if (orderNo != null && orderNo.isNotEmpty) {
      body['orderNo'] = orderNo;
    } else {
      body['status'] = 2;
    }

    return (await post(
      '/order/getPayList',
      body: body,
      model: List<PaymentHistoryModel>,
    )).paymentHistory;
  }

  // 獲取: 劇集解鎖紀錄
  Future loadEpisodeUnlockHistory() async {
    return await post('/order/getUnlockList');
  }

  // 獲取: 自動解鎖紀錄
  Future<List<CollectModel>> loadAutoUnlockHistory() async {
    return (await post(
      '/theater/collectList',
      model: List<MediaModel>,
    )).collectItems;
  }

  // 獲取: Bonus 獲取紀錄
  Future<List<BonusAcquisitionHistoryModel>> loadBonusAcquisitionHistory({
    int pageIndex = 1,
    int pageSize = 10,
  }) async {
    return (await post(
      // '/order/getCoinList',
      // '/userBonus/pageRecords', // 切域名後使用
      '/userBenefits/bonus/pageLogs',
      body: {'pageNo': pageIndex, 'pageSize': pageSize},
      model: List<BonusAcquisitionHistoryModel>,
      isMap: false,
    )).bonusAcquisitionHistory;
  }

  // 操作: 兌換邀請碼
  Future<bool> doRedemption(String code) async {
    return (await post(
          '/gift/exchange',
          body: {'gift_code': code},
          displayToast: true,
        )).code ==
        200;
  }

  // 獲取: 訂單號
  Future<OrderModel> loadOrderNo(int gearId) async {
    int payType = Platform.isIOS ? 2 : 1; // 1: GooglePay, 2: ApplePay

    return (await post(
      '/order/makeOrder',
      body: {'gear_id': gearId, 'payType': payType, 'position': 'shop'},
      model: OrderModel,
    )).orderItem;
  }

  // 獲取: 廣告配置
  Future<AdvertisementConfigModel> loadAdvertisementConfig() async {
    return (await post(
      // '/ad/getShowAdConfigV2',
      '/ad/getShowConfig',
      model: AdvertisementConfigModel,
    )).advertisementConfig;
  }

  // 獲取: 啟動廣告
  Future<LaunchAdvertisementModel> loadLaunchAdvertisement() async {
    return (await post(
      // '/app/overlayAD',
      '/ad/getOverlayConfig',
      model: LaunchAdvertisementModel,
    )).advertisementLaunch;
  }

  // 操作: 已看過獎勵頁廣告
  Future didWatchAdvertisement({
    required int activity_id,
    required int activity_value_id,
  }) async {
    return await post(
      '/activity/watchAd/award/claim',
      body: {
        'activity_id': activity_id,
        'activity_value_id': activity_value_id,
      },
    );
  }

  // 操作: 三方登錄領取獎勵
  Future didLoginReward({
    required int activity_id,
    required int activity_value_id,
  }) async {
    return await post(
      '/activity/sns/award/claim',
      body: {
        'activity_id': activity_id,
        'activity_value_id': activity_value_id,
      },
    );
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

/column/columnTypeList
/ad/getShowAdConfigV2
/column/zoneColumnListNew
/column/columnTheaterList
/user/bindAppsflyer
/user/bindFcmRegistrationToken
/messages/announcement

/activity/award
/activity/watchAd
/activity/extraCheckIn7 - spec 已移除 7D vip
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

*/

  /*
用戶簽到 /activity/sign → /activity/getActivityInfo → /user/userBase
完成社群任務 /activity/SnsActivity → /activity/getActivityInfo → /user/userBase
點擊＋５bonus activity/award → activity/getActivityInfo → user/userBase
*/

  // 獲取: 活動任務資訊
  // 用途: 獲取所有活動任務（簽到、新手任務、每日任務、社群任務）
  // 調用時機: 進入獎勵頁面時、任務完成後刷新
  // 返回: 所有活動任務的狀態和資訊
  Future<ActivityInfoModel> loadActivityInfo() async {
    return (await post(
      '/activity/getActivityInfo',
      model: ActivityInfoModel,
    )).activityInfo;
  }

  /// 操作: 用戶簽到
  /// 用途: 用戶每日簽到，獲取簽到獎勵
  /// 調用時機: 用戶點擊簽到按鈕
  /// 參數:
  ///   - activityId: 活動 ID
  /// 返回: 簽到結果（簽到天數、獎勵數量、明日獎勵、一日通行證到期時間）
  Future<SignResultModel> doSign({
    required int activity_id,
    required int activity_value_id,
  }) async {
    return (await post(
      '/activity/checkin/award/claim',
      body: {'activity_id': activity_id, 'activity_value_id': activity_id},
      model: SignResultModel,
    )).signResult;
  }

  /// 操作: 領取任務獎勵
  /// 用途: 領取各種任務獎勵（登入任務、觀看集數獎勵等）
  /// 調用時機: 任務完成後點擊領取、登入任務自動領取
  /// 參數:
  ///   - activityId: 活動 ID
  ///   - activityValueId: 活動任務項 ID
  /// 返回: 基本響應（成功/失敗）
  Future<BasicModel> doClaimTaskAward({
    required String activityId,
    required String activityValueId,
  }) async {
    return await post(
      '/activity/award',
      body: {'activity_id': activityId, 'activity_value_id': activityValueId},
    );
  }

  /// 操作: 領取社群任務獎勵
  /// 用途: 完成社群任務（Facebook/TikTok）後領取獎勵
  /// 調用時機: 用戶訪問社群頁面後返回 App 時調用
  /// 參數:
  ///   - activityId: 活動 ID
  ///   - activityValueId: 活動任務項 ID
  /// 返回: 基本響應（成功/失敗）
  Future<BasicModel> doClaimSocialTaskAward({
    required String activityId,
    required String activityValueId,
  }) async {
    return await post(
      '/activity/SnsActivity',
      body: {'activity_id': activityId, 'activity_value_id': activityValueId},
    );
  }
}
