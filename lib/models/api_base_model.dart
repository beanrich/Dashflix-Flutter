import 'package:dashflix/models/api_update_model.dart';
import 'package:dashflix/models/api_device_login_model.dart';
import 'package:dashflix/models/bonus_acquisition_history_model.dart';
import 'package:dashflix/models/episode_model.dart';
import 'package:dashflix/models/news_model.dart';
import 'package:dashflix/models/theater_detail_model.dart';
import 'package:dashflix/models/user_provider.dart';
import 'package:logger/logger.dart';

// 接口基礎數據模型
class APIBaseModel {
  int code = 0;
  String msg = '';
  dynamic data;
  Map<dynamic, dynamic> dataMap = {};
  List<dynamic> dataList = [];

  APIBaseModel.fromJson(Map<String, dynamic> map, {dynamic model}) {
    code = map['code'] ?? 0;
    msg = map['msg'] ?? '';

    //
    var sas = map['data'];
    if (sas is Map) {
      this.dataMap = sas;
    } else if (sas is List) {
      dataList = sas;
    }

    var dataMap = map['data'] ?? {};

    if (model == List<BonusAcquisitionHistoryModel>) {
      data = toList(data, model);
    } else if (model == APIUpdateModel) {
      // 版本更新
      data = APIUpdateModel.fromJson(dataMap);
    } else if (model == LoginModel) {
      // 登錄
      data = LoginModel.fromJson(dataMap);
    } else if (model == UserProvider) {
      // 獲取用戶訊息
      data = UserProvider.fromJson(dataMap);
    } else if (model == EpisodeModel) {
      // 首頁劇集列表

      // data = EpisodeModel.fromJson(dataList);
      List<EpisodeModel> items = [];
      for (var datum in dataList) {
        items.add(EpisodeModel.fromJson(datum));
      }
      data = items;
    } else if (model == TheaterDetailModel) {
      // 劇集詳情
      try {
        data = TheaterDetailModel.fromJson(dataMap);
      } catch (e) {
        print(e);
      }
    } else if (model == NewsModel) {
      // 劇集詳情
      try {
        data = NewsModel.fromJson(dataMap);
      } catch (e) {
        print(e);
      }
    } else if (model != null) {
      Logger().e('發生例外，無法解析的數據模型: ${model.toString()}');
    }
  }

  dynamic toList(dynamic data, dynamic model) {
    List<dynamic> items = [];

    for (var datum in data) {
      if (model == BonusAcquisitionHistoryModel) {
        items.add(BonusAcquisitionHistoryModel.fromJson(datum));
      }
    }

    return items;
  }
}
