import 'package:dashflix/models/reward/task_block_model.dart';
import 'package:dashflix/models/reward/task_info_model.dart';
import 'package:dashflix/models/reward/task_sign_in_info_model.dart';

/// 活動資訊模型
class ActivityInfoModel {
  int bonus = 0;
  List<TaskInfoModel> info = [];
  // TaskSignIn2Model www = TaskSignIn2Model();

  ActivityInfoModel();
  ActivityInfoModel.fromJson(Map<String, dynamic> map) {
    bonus = map['bonus'] ?? 0;

    var data = map['info'];

    // print(data is List);
    // print(data is Map);
    // print(data);

    // if (data is List) {
    for (var datum in data) {
      info.add(TaskInfoModel.fromJson(datum));
    }
    // } else {
    //   www = TaskSignIn2Model.fromJson(data);
    // }
  }

  // int coins = 0;
  // List<ActivityInfo> info = [];

  // ActivityInfoModel();
  // // ActivityInfoModel({this.coins, this.info});

  // ActivityInfoModel.fromJson(Map<String, dynamic> json) {
  //   coins = json['coins'];

  //   // List w = json['info'] ?? [];
  //   // info = w.map((item) => ActivityInfo.fromJson(item)).toList();
  //   // info = (json['info'] ?? [])
  //   //     // .toList()
  //   //     .map((item) => ActivityInfo.fromJson(item))
  //   //     .toList();

  //   var w = json['info'] ?? [];
  //   for (var datum in w) {
  //     info.add(ActivityInfo.fromJson(datum));
  //   }
  //   // .toList();

  //   // info= json['info'] != null
  //   //     ? (json['info'] as List)
  //   //           .map((item) => ActivityInfo.fromJson(item))
  //   //           .toList()
  //   //     : null,
  // }
}

/// 單個活動資訊
class ActivityInfo {
  int activityId = 0;
  String activityName = '';
  dynamic activityInfo; // 可能是不同結構，根據 activityId 解析

  ActivityInfo();
  // ActivityInfo({this.activityId, this.activityName, this.activityInfo});

  ActivityInfo.fromJson(Map<String, dynamic> json) {
    activityId = json['activity_id'] ?? 0;
    activityName = json['activity_name'] ?? '';
    // activityInfo: json['activity_info'],
    // );
  }
}
