class EpisodeDetailModel {
  int column_type_id = 0;
  int theater_id = 0;
  String column_title = '';
  String img_url = '';
  int tag_color = 0;
  String tag_title = '';
  int special_discount_type = 0;
  int special_discount_en = 0;
  int special_discount_end_time = 0;
  String ad_jump_type = '';
  String ad_jump_url = '';
  int ad_jump_theater_id = 0;
  String hot = '';
  String description = '';
  String release_date = '';
  String preview_type = '';
  String preview_resource_url = '';
  String rank = '';
  List theater_tag = [];
  int status = 0;
  int collect_status = 0;
  int last_watch_chapter_id = 0;
  int current_chapter_id = 0;
  String img_background_url = '';

  //
  EpisodeDetailModel.from(Map<String, dynamic> map) {
    column_type_id = map['column_type_id'] ?? 0;
    theater_id = map['theater_id'] ?? 0;
    column_title = map['column_title'] ?? '';
    img_url = map['img_url'] ?? '';
    tag_color = map['tag_color'] ?? 0;
    tag_title = map['tag_title'] ?? '';
    special_discount_type = map['special_discount_type'] ?? 0;
    special_discount_en = map['special_discount_en'] ?? 0;
    special_discount_end_time = map['special_discount_end_time'] ?? 0;
    ad_jump_type = map['ad_jump_type'] ?? '';
    ad_jump_url = map['ad_jump_url'] ?? '';
    ad_jump_theater_id = map['ad_jump_theater_id'] ?? 0;
    hot = map['hot'] ?? '';
    description = map['description'] ?? '';
    release_date = map['release_date'] ?? '';
    preview_type = map['preview_type'] ?? '';
    preview_resource_url = map['preview_resource_url'] ?? '';
    rank = map['rank'] ?? '';
    theater_tag = map['theater_tag'] ?? [];
    status = map['status'] ?? 0;
    collect_status = map['collect_status'] ?? 0;
    last_watch_chapter_id = map['last_watch_chapter_id'] ?? 0;
    current_chapter_id = map['current_chapter_id'] ?? 0;
    img_background_url = map['img_background_url'] ?? '';
  }
}
