import 'package:dashflix/models/home_channel_column_model.dart';
import 'package:dashflix/models/media_model.dart';

class HomeChannelMediaModel {
  int column_type_id = 0;
  int app_id = 0;
  String language = '';
  String column_type_name = '';
  int p_id = 0;
  int show_amount = 0;
  int show_type = 0;
  int sort = 0;
  String column_type_code = '';
  List<HomeChannelColumnModel> columns = [];

  HomeChannelMediaModel();
  HomeChannelMediaModel.fromJson(Map<String, dynamic> map) {
    column_type_id = map['column_type_id'] ?? 0;
    app_id = map['app_id'] ?? 0;
    language = map['language'] ?? '';
    column_type_name = map['column_type_name'] ?? '';
    p_id = map['p_id'] ?? 0;
    show_amount = map['show_amount'] ?? 0;
    show_type = map['show_type'] ?? 0;
    sort = map['sort'] ?? 0;
    column_type_code = map['column_type_code'] ?? '';

    var data = map['columns'] ?? [];
    for (var datum in data) {
      columns.add(HomeChannelColumnModel.fromJson(datum));
    }
  }
}
