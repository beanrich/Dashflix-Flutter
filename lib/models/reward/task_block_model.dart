import 'package:dashflix/models/reward/task_info_model.dart';

class TaskBlockModel {
  int bonus = 0;
  List<TaskInfoModel> info = [];

  TaskBlockModel();
  TaskBlockModel.fromJson(Map<String, dynamic> map) {
    bonus = map['bonus'] ?? 0;

    var data = map['info'] ?? 0;
    for (var datum in data) {
      info.add(TaskInfoModel.fromJson(datum));
    }
  }
}
