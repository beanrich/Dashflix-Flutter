class ConfigModel {
  int column_top_id = 0;
  int column_shorts_pid = 0;
  List<dynamic> column_jump_pages = [];

  ConfigModel();
  ConfigModel.fromJson(Map<String, dynamic> map) {
    column_top_id = map['column_top_id'] ?? 0;
    column_shorts_pid = map['column_shorts_pid'] ?? 0;

    // var data = map['column_top_id'] ?? [];
    // for (var datum in data) {
    //   column_jump_pages.add(datum);
    // }
  }
}
