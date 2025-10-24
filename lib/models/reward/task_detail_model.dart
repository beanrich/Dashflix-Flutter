class TaskDetailModel {
  String activity_lang_mark = '';
  int activity_value = 0;
  String active_jump_type = '';
  int activity_value_id = 0;
  int award = 0;
  String activity_value_title = '';
  int activity_id = 0;
  int count = 0;
  int repetition_time = 0;
  String content = '';
  int status = 0;

  TaskDetailModel();
  TaskDetailModel.fromJson(Map<String, dynamic> map) {
    activity_lang_mark = map['activity_lang_mark'] ?? '';
    activity_value = map['activity_value'] ?? 0;
    active_jump_type = map['active_jump_type'] ?? '';
    activity_value_id = map['activity_value_id'] ?? 0;
    award = map['award'] ?? 0;
    activity_value_title = map['activity_value_title'] ?? '';
    activity_id = map['activity_id'] ?? 0;
    count = map['count'] ?? 0;
    repetition_time = map['repetition_time'] ?? 0;
    content = map['content'] ?? '';
    status = map['status'] ?? 0;
  }
}
