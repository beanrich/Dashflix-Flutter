import 'package:dashflix/models/activity_info_model.dart';
import 'package:dashflix/models/api_update_model.dart';
import 'package:dashflix/models/api_device_login_model.dart';
import 'package:dashflix/models/bonus_acquisition_history_model.dart';
import 'package:dashflix/models/collect_model.dart';
import 'package:dashflix/models/episode_model.dart';
import 'package:dashflix/models/media_detail_model.dart';
import 'package:dashflix/models/media_model.dart';
import 'package:dashflix/models/news_model.dart';
import 'package:dashflix/models/payment_history_model.dart';
import 'package:dashflix/models/sign_result_model.dart';
import 'package:dashflix/models/theater_detail_model.dart';
import 'package:dashflix/models/user_provider.dart';
import 'package:dashflix/models/watch_history_model.dart';
import 'package:logger/logger.dart';

// 接口基礎數據模型
class BasicModel {
  int code = 0;
  String msg = '';
  // dynamic data;
  Map<dynamic, dynamic> dataMap = {};
  List<dynamic> dataList = [];

  // 設備登錄、蘋果/谷歌/臉書登錄、登出、註銷帳號
  LoginModel loginModel = LoginModel();

  // 用戶詳情
  UserProvider userModel = UserProvider();

  // 用戶協議、隱私政策
  NewsModel newsModels = NewsModel();

  // Bonus 領取紀錄
  List<BonusAcquisitionHistoryModel> bonusAcquisitionHistory = [];

  // 更新
  APIUpdateModel upgradeModel = APIUpdateModel();

  // 視頻詳情
  MediaDetailModel mediaDetail = MediaDetailModel();

  // 充值紀錄
  List<PaymentHistoryModel> paymentHistory = [];

  // 觀影紀錄
  List<WatchHistoryModel> watchHistory = [];

  // 收藏的視頻列表
  List<CollectModel> collectItems = [];

  // 活動資訊
  ActivityInfoModel activityInfo = ActivityInfoModel();

  // 簽到結果
  SignResultModel signResult = SignResultModel();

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

    // if (needConvert) {
    //   data = isMap ? toMap(map['data'], model) : toList(map['data'], model);
    // }

    // 設備登錄、蘋果/谷歌/臉書登錄、登出、註銷帳號
    if (model == LoginModel) {
      loginModel = LoginModel.fromJson(data);
    }

    // 用戶詳情
    if (model == UserProvider) {
      userModel = UserProvider.fromJson(data);
    }

    // 更新
    if (model == APIUpdateModel) {
      upgradeModel = APIUpdateModel.fromJson(data);
    }

    // 視頻詳情
    if (model == MediaDetailModel) {
      mediaDetail = MediaDetailModel.fromJson(data);
    }

    // Bonus 獲取紀錄
    if (model == List<BonusAcquisitionHistoryModel>) {
      for (var datum in data) {
        bonusAcquisitionHistory.add(
          BonusAcquisitionHistoryModel.fromJson(datum),
        );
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
  }

  //
  dynamic toMap(Map<String, dynamic> map, dynamic model) {
    if (model == APIUpdateModel) {
      // 版本更新
      return APIUpdateModel.fromJson(map);
    } else if (model == LoginModel) {
      // 登錄
      return LoginModel.fromJson(map);
    } else if (model == UserProvider) {
      // 獲取用戶訊息
      return UserProvider.fromJson(map);
    } else if (model == EpisodeModel) {
      // 首頁劇集列表
      List<EpisodeModel> items = [];
      for (var datum in dataList) {
        items.add(EpisodeModel.fromJson(datum));
      }
      return items;
    } else if (model == TheaterDetailModel) {
      // 劇集詳情
      return TheaterDetailModel.fromJson(map);
    } else if (model == NewsModel) {
      // 劇集詳情
      return NewsModel.fromJson(map);
    } else if (model != null) {
      Logger().e('發生例外，無法解析的數據模型: ${model.toString()}');
    }
  }

  //
  List<dynamic> toList(List<dynamic> data, dynamic model) {
    List<dynamic> items = [];

    for (var datum in data) {
      if (model == BonusAcquisitionHistoryModel) {
        items.add(BonusAcquisitionHistoryModel.fromJson(datum));
      }
    }

    return items;
  }
}
