import 'package:dashflix/models/home_channel_column_model.dart';

class ShortMediaModel {
  String language = '';
  int sort = 0;
  // "columns": [
  //     {
  //         "sort": 0,
  //         "column_id": 602,
  //         "column_type_id": 39,
  //         "column_title": "640_1137",
  //         "column_remake": "123",
  //         "jump_type": 1,
  //         "jump_id": 1987,
  //         "img_url": "http://cdn-aws.going-mars.com/uploadfile/20250711/802190996552036352.png",
  //         "tag_color": 0,
  //         "tag_title": "",
  //         "jump_info": {
  //             "intro": null,
  //             "sort": 0,
  //             "theater_id": 1987,
  //             "theater_name": "JTEST0227",
  //             "theater_pid": 0,
  //             "category_id": "[74]",
  //             "tags_id": "[]",
  //             "key_words": null,
  //             "cover_img": "http://cdn-aws.going-mars.com/uploadfile/20250407/767803978778992640.jpg",
  //             "banner_img": "http://cdn-aws.going-mars.com/uploadfile/20250227/753627025494790144.png",
  //             "tag_color": 1,
  //             "tag_title": "HOT",
  //             "play_count": 0
  //         }
  //     },
  //     {
  //         "sort": 0,
  //         "column_id": 865,
  //         "column_type_id": 39,
  //         "column_title": "Taming The Billionaire My Seductive Toy",
  //         "column_remake": "400_100",
  //         "jump_type": 1,
  //         "jump_id": 10000,
  //         "img_url": "http://cdn-aws.going-mars.com/uploadfile/20250709/801511002683224064.png",
  //         "tag_color": 0,
  //         "tag_title": "",
  //         "jump_info": {
  //             "intro": null,
  //             "sort": 0,
  //             "theater_id": 10000,
  //             "theater_name": "Taming The Billionaire My Seductive Toy",
  //             "theater_pid": 0,
  //             "category_id": "[74]",
  //             "tags_id": "[34]",
  //             "key_words": "110",
  //             "cover_img": "http://cdn-aws.going-mars.com/images/20250115/738023482138308608.jpg",
  //             "banner_img": "http://cdn-aws.going-mars.com/images/20250115/738023482138308608.jpg",
  //             "tag_color": 1,
  //             "tag_title": "HOT",
  //             "play_count": 348
  //         }
  //     }
  // ],
  int column_type_id = 0;
  int app_id = 0;
  String column_type_name = '';
  int p_id = 0;
  int show_amount = 0;
  int show_type = 0;
  String column_type_code = '';
  List<HomeChannelColumnModel> columns = [];

  ShortMediaModel();
  ShortMediaModel.fromJson(Map<String, dynamic> map) {
    language = map['language'] ?? '';
    sort = map['sort'] ?? 0;
    column_type_id = map['column_type_id'] ?? 0;
    app_id = map['app_id'] ?? 0;
    column_type_name = map['column_type_name'] ?? '';
    p_id = map['p_id'] ?? 0;
    show_amount = map['show_amount'] ?? 0;
    show_type = map['show_type'] ?? 0;
    column_type_code = map['column_type_code'] ?? '';

    //
    var data = map['columns'] ?? [];
    for (var datum in data) {
      columns.add(HomeChannelColumnModel.fromJson(datum));
    }
  }
}
