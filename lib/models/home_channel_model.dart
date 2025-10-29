class HomeChannelModel {
  int column_type_id = 0;
  String column_type_code = '';
  String column_type_name = '';
  int p_id = 0;
  int show_amount = 0;
  int show_type = 0;

  HomeChannelModel();
  HomeChannelModel.fromJson(Map<String, dynamic> map) {
    column_type_id = map['column_type_id'] ?? 0;
    column_type_code = map['column_type_code'] ?? '';
    column_type_name = map['column_type_name'] ?? '';
    p_id = map['p_id'] ?? 0;
    show_amount = map['show_amount'] ?? 0;
    show_type = map['show_type'] ?? 0;
  }
}
