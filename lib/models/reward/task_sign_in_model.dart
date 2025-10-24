import 'package:dashflix/models/reward/task_sign_in_info_model.dart';
import 'package:dashflix/models/reward/task_sign_in_daily_model.dart';

class TaskSignInModel {
  TaskSignInInfoModel sign_info = TaskSignInInfoModel();
  List<TaskSignInDailyModel> sign_calendar = [];

  TaskSignInModel();
  TaskSignInModel.fromJson(Map<String, dynamic> map) {
    sign_info = TaskSignInInfoModel.fromJson(map['sign_info'] ?? {});

    var data = map['sign_calendar'] ?? {};
    for (var datum in data) {
      sign_calendar.add(TaskSignInDailyModel.fromJson(datum));
    }
  }
}
