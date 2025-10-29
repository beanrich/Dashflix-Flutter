import 'package:dashflix/models/media_chapter_model.dart';
import 'package:dashflix/models/media_model.dart';

class HomeChannelColumnModel {
  int column_id = 0;
  int column_type_id = 0;
  String column_title = '';
  String column_remake = '';
  int jump_type = 0;
  int jump_id = 0;
  String img_url = '';
  int sort = 0;
  int tag_color = 0;
  String tag_title = '';
  MediaModel jump_info = MediaModel();
  MediaModel theater = MediaModel();
  String key_words = '';

  // 內部使用
  List<MediaChapterModel> chapters = [];

  HomeChannelColumnModel();
  HomeChannelColumnModel.fromJson(Map<String, dynamic> map) {
    column_id = map['column_id'] ?? 0;
    column_type_id = map['column_type_id'] ?? 0;
    column_title = map['column_title'] ?? '';
    column_remake = map['column_remake'] ?? '';
    jump_type = map['jump_type'] ?? 0;
    jump_id = map['jump_id'] ?? 0;
    img_url = map['img_url'] ?? '';
    sort = map['sort'] ?? 0;
    tag_color = map['tag_color'] ?? 0;
    tag_title = map['tag_title'] ?? '';
    jump_info = MediaModel.fromJson(map['jump_info'] ?? {});
    theater = MediaModel.fromJson(map['theater'] ?? {});
    key_words = map['key_words'] ?? '';
  }
}
