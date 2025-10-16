import 'package:dashflix/models/media_detail_model.dart';

class H5MediaModel {
  int jump_id = 0;
  String column_title = '';
  String img_url = '';
  int column_type_id = 0;
  String column_remake = '';
  int is_show_tag = 0;
  String tag_txt = '';
  int tag_index = 0;
  String h5_banner_img = '';
  MediaDetailModel detail = MediaDetailModel();

  H5MediaModel();
  H5MediaModel.fromJson(Map<String, dynamic> map) {
    jump_id = map['jump_id'] ?? 0;
    column_title = map['column_title'] ?? '';
    img_url = map['img_url'] ?? '';
    column_type_id = map['column_type_id'] ?? 0;
    column_remake = map['column_remake'] ?? '';
    is_show_tag = map['is_show_tag'] ?? 0;
    tag_txt = map['tag_txt'] ?? '';
    tag_index = map['tag_index'] ?? 0;
    h5_banner_img = map['h5_banner_img'] ?? '';

    detail = MediaDetailModel.fromJson(map['detail'] ?? {});
  }
}
