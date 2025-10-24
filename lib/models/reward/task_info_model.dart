import 'package:dashflix/models/reward/task_detail_model.dart';
import 'package:dashflix/models/reward/task_sign_in_model.dart';

class TaskInfoModel {
  int activity_id = 0;
  String activity_name = '';
  TaskSignInModel sign_in_task = TaskSignInModel(); // 簽到任務
  List<TaskDetailModel> activity_info = []; // 活動訊息

  TaskInfoModel();
  TaskInfoModel.fromJson(Map<String, dynamic> map) {
    activity_id = map['activity_id'] ?? 0;
    activity_name = map['activity_name'] ?? '';

    var data = map['activity_info'];

    if (data is Map) {
      sign_in_task = TaskSignInModel.fromJson(map['activity_info'] ?? {});
    } else {
      for (var datum in data) {
        activity_info.add(TaskDetailModel.fromJson(datum));
      }
    }
  }
}
