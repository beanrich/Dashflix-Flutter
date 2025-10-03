class MediaModel {
  String hash_uuid = '';
  int app_id = 0;
  int uid = 0;
  int theater_id = 0;
  String language = '';
  int chapter_id = 0;
  int progress = 0;
  int is_finish = 0;
  int is_collect = 0;
  int is_deleted = 0;
  int is_show = 0;
  int created_at = 0;
  int updated_at = 0;
  int recent_chapter_title = 0;
  int recent_chapter_id = 0;
  String theater_name = '';
  String cover_img = '';
  int last_chapter = 0;
  String tags_id = '';
  String update_time = '';
  int play_count = 0;

  MediaModel();
  MediaModel.fromJson(Map<String, dynamic> map) {
    hash_uuid = map['hash_uuid'] ?? '';
    app_id = map['app_id'] ?? 0;
    uid = map['uid'] ?? 0;
    theater_id = map['theater_id'] ?? 0;
    language = map['language'] ?? '';
    chapter_id = map['chapter_id'] ?? 0;
    progress = map['progress'] ?? 0;
    is_finish = map['is_finish'] ?? 0;
    is_collect = map['is_collect'] ?? 0;
    is_deleted = map['is_deleted'] ?? 0;
    is_show = map['is_show'] ?? 0;
    created_at = map['created_at'] ?? 0;
    updated_at = map['updated_at'] ?? 0;
    recent_chapter_title = map['recent_chapter_title'] ?? 0;
    recent_chapter_id = map['recent_chapter_id'] ?? 0;
    theater_name = map['theater_name'] ?? '';
    cover_img = map['cover_img'] ?? '';
    last_chapter = map['last_chapter'] ?? 0;
    tags_id = map['tags_id'] ?? '';
    update_time = map['update_time'] ?? '';
    play_count = map['play_count'] ?? 0;
  }
}
