class MoreYouLikeMediaModel {
  int theater_id = 0;
  String theater_name = '';
  int theater_pid = 0;
  String category_id = '';
  String tags_id = '';
  String cover_img = '';
  String banner_img = '';
  String intro = '';
  String key_words = '';
  int tag_color = 0;
  String tag_title = '';
  double relevance_score = 0.0;
  int play_count = 0;

  MoreYouLikeMediaModel();
  MoreYouLikeMediaModel.fromJson(Map<String, dynamic> map) {
    theater_id = map['theater_id'] ?? 0;
    theater_name = map['theater_name'] ?? '';
    theater_pid = map['theater_pid'] ?? 0;
    category_id = map['category_id'] ?? '';
    tags_id = map['tags_id'] ?? '';
    cover_img = map['cover_img'] ?? '';
    banner_img = map['banner_img'] ?? '';
    intro = map['intro'] ?? '';
    key_words = map['key_words'] ?? '';
    tag_color = map['tag_color'] ?? 0;
    tag_title = map['tag_title'] ?? '';
    relevance_score = map['relevance_score'] ?? 0.0;
    play_count = map['play_count'] ?? 0;
  }
}
