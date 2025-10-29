import 'package:dashflix/models/activity_info_model.dart';
import 'package:dashflix/models/advertisement/advertisement_config_model.dart';
import 'package:dashflix/models/advertisement/advertisement_launch_model.dart';
import 'package:dashflix/models/media_chapter_model.dart';
import 'package:dashflix/models/search_hint_text_model.dart';
import 'package:dashflix/models/short_media_model.dart';
import 'package:dashflix/models/update_model.dart';
import 'package:dashflix/models/config_model.dart';
import 'package:dashflix/models/home_channel_media_model.dart';
import 'package:dashflix/models/home_channel_model.dart';
import 'package:dashflix/models/login_model.dart';
import 'package:dashflix/models/bonus_acquisition_history_model.dart';
import 'package:dashflix/models/collect_model.dart';
import 'package:dashflix/models/media_detail_model.dart';
import 'package:dashflix/models/media_model.dart';
import 'package:dashflix/models/more_you_like_media_model.dart';
import 'package:dashflix/models/news_model.dart';
import 'package:dashflix/models/order_model.dart';
import 'package:dashflix/models/payment_history_model.dart';
import 'package:dashflix/models/subscription_package_model.dart';
import 'package:dashflix/models/watch_advertisement_reward_model.dart';
import 'package:dashflix/models/sign_result_model.dart';
import 'package:dashflix/models/user_provider.dart';
import 'package:dashflix/models/watch_history_model.dart';

// 接口基礎數據模型
class BasicModel {
  int code = 0;
  String msg = '';

  Map<dynamic, dynamic> dataMap = {};
  List<dynamic> dataList = [];

  // 設備登錄、蘋果/谷歌/臉書登錄、登出、註銷帳號
  LoginModel loginModel = LoginModel();

  // 用戶詳情
  UserProvider userModel = UserProvider();

  // 用戶協議、隱私政策
  NewsModel newsModels = NewsModel();

  // 廣告配置
  AdvertisementConfigModel advertisementConfig = AdvertisementConfigModel();

  // 啟動廣告
  LaunchAdvertisementModel advertisementLaunch = LaunchAdvertisementModel();

  // 首頁頻道列表
  List<HomeChannelModel> channelItems = [];

  // 首頁頻道視頻列表
  List<HomeChannelMediaModel> channelMediaItems = [];

  // 猜你喜歡的視頻
  List<MoreYouLikeMediaModel> moreYouLikeItems = [];

  // Bonus 領取紀錄
  List<BonusAcquisitionHistoryModel> bonusAcquisitionHistory = [];

  // 更新
  UpdateModel upgradeModel = UpdateModel();

  // 系統配置
  ConfigModel config = ConfigModel();

  // 視頻列表
  List<MediaModel> mediaItems = [];

  // 視頻詳情
  MediaDetailModel mediaDetail = MediaDetailModel();

  // 視頻擁有的章節
  List<MediaChapterModel> chapterItems = [];

  // 短視頻列表
  List<ShortMediaModel> shortItems = [];

  // 充值紀錄
  List<PaymentHistoryModel> paymentHistory = [];

  // 觀影紀錄
  List<WatchHistoryModel> watchHistory = [];

  // 收藏的視頻列表
  List<CollectModel> collectItems = [];

  // 觀觀看廣告可解鎖的章節數
  WatchAdvertisementRewardModel adRewardModel = WatchAdvertisementRewardModel();

  // 活動資訊
  ActivityInfoModel activityInfo = ActivityInfoModel();

  // 簽到結果
  SignResultModel signResult = SignResultModel();

  // 可供訂閱的套餐列表
  List<SubscriptionPackageModel> subscriptionPackageItems = [];

  // 訂單訊息
  OrderModel orderItem = OrderModel();

  // 搜索提示詞
  List<SearchHintTextModel> searchHintItems = [];

  //
  BasicModel();
  BasicModel.fromJson(
    Map<String, dynamic> map, {
    bool needConvert = true,
    dynamic model,
    bool isMap = true,
  }) {
    code = map['code'] ?? 0;
    msg = map['msg'] ?? '';

    if (!needConvert) return;

    var data = map['data'];

    // return;

    // if (isMap && model == null) {
    //   dataMap = data;
    // }

    // 設備登錄、蘋果/谷歌/臉書登錄、登出、註銷帳號
    if (model == LoginModel) {
      loginModel = LoginModel.fromJson(data);
    }

    // 用戶詳情
    if (model == UserProvider) {
      userModel = UserProvider.fromJson(data);
    }

    // 廣告配置
    if (model == AdvertisementConfigModel) {
      advertisementConfig = AdvertisementConfigModel.fromJson(data);
    }

    // 啟動廣告
    if (model == LaunchAdvertisementModel) {
      advertisementLaunch = LaunchAdvertisementModel.fromJson(data);
    }

    // 更新
    if (model == UpdateModel) {
      upgradeModel = UpdateModel.fromJson(data);
    }

    // 系統配置
    if (model == ConfigModel) {
      config = ConfigModel.fromJson(data);
    }

    // 首頁頻道列表
    if (model == List<HomeChannelModel>) {
      for (var datum in data) {
        channelItems.add(HomeChannelModel.fromJson(datum));
      }
    }

    // 首頁頻道視頻列表
    if (model == List<HomeChannelMediaModel>) {
      for (var datum in data) {
        channelMediaItems.add(HomeChannelMediaModel.fromJson(datum));
      }
    }

    // 視頻列表
    if (model == List<MediaModel>) {
      var list = data['list'] ?? [];
      for (var datum in list) {
        mediaItems.add(MediaModel.fromJson(datum));
      }
    }

    // 視頻詳情
    if (model == MediaDetailModel) {
      mediaDetail = MediaDetailModel.fromJson(data);
    }

    // 視頻擁有的章節
    if (model == List<MediaChapterModel>) {
      for (var datum in data) {
        chapterItems.add(MediaChapterModel.fromJson(datum));
      }
    }

    // 短視頻列表
    if (model == List<ShortMediaModel>) {
      for (var datum in data) {
        shortItems.add(ShortMediaModel.fromJson(datum));
      }
    }

    // 猜你喜歡的視頻
    if (model == List<MoreYouLikeMediaModel>) {
      for (var datum in data) {
        moreYouLikeItems.add(MoreYouLikeMediaModel.fromJson(datum));
      }
    }

    // Bonus 獲取紀錄
    if (model == List<BonusAcquisitionHistoryModel>) {
      for (var datum in data) {
        bonusAcquisitionHistory.add(
          BonusAcquisitionHistoryModel.fromJson(datum),
        );
      }
    }

    // 充值紀錄
    if (model == List<PaymentHistoryModel>) {
      var list = data['payRecords'] ?? [];
      for (var datum in list) {
        paymentHistory.add(PaymentHistoryModel.fromJson(datum));
      }
    }

    // 觀影紀錄
    if (model == List<WatchHistoryModel>) {
      for (var datum in data) {
        watchHistory.add(WatchHistoryModel.fromJson(datum));
      }
    }

    // 收藏的視頻列表
    if (model == List<CollectModel>) {
      for (var datum in data) {
        collectItems.add(CollectModel.fromJson(datum));
      }
    }

    // 活動資訊
    if (model == ActivityInfoModel) {
      activityInfo = ActivityInfoModel.fromJson(data);
    }

    // 簽到結果
    if (model == SignResultModel) {
      signResult = SignResultModel.fromJson(data);
    }

    // 觀看廣告可解鎖的章節數
    if (model == WatchAdvertisementRewardModel) {
      adRewardModel = WatchAdvertisementRewardModel();
      adRewardModel.counts = data.toInt();
    }

    // 可供訂閱的套餐列表
    if (model == List<SubscriptionPackageModel>) {
      var list = data['paymentGears'];
      for (var datum in list) {
        subscriptionPackageItems.add(SubscriptionPackageModel.fromJson(datum));
      }
    }

    // 訂單訊息
    if (model == OrderModel) {
      orderItem = OrderModel.fromJson(data);
    }

    // 搜索提示詞
    if (model == List<SearchHintTextModel>) {
      for (var datum in data) {
        searchHintItems.add(SearchHintTextModel.fromJson(datum));
      }
    }
  }
}
