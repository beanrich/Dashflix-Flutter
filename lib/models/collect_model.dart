class CollectModel {
  int theater_id = 0;
  String theater_name = '';
  int chapter_id = 0;
  String chapter_title = '';
  String cover_img = '';
  int last_chapter = 0;
  String tags_id = '';
  String description = '';
  String theater_type = '';
  String preview_type = '';
  String preview_resource_url = '';

  CollectModel.fromJson(Map<String, dynamic> map) {
    theater_id = map['theater_id'] ?? 0;
    theater_name = map['theater_name'] ?? '';
    chapter_id = map['chapter_id'] ?? 0;
    chapter_title = map['chapter_title'] ?? '';
    cover_img = map['cover_img'] ?? '';
    last_chapter = map['last_chapter'] ?? 0;
    tags_id = map['tags_id'] ?? '';
    description = map['description'] ?? '';
    theater_type = map['theater_type'] ?? '';
    preview_type = map['preview_type'] ?? '';
    preview_resource_url = map['preview_resource_url'] ?? '';
  }
}
