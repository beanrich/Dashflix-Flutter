class MediaChapterModel {
  int chapter_id = 0;
  String chapter_title = '';
  int theater_id = 0;
  int price = 0;
  String video_url = '';
  String cover_img = '';
  int like_amount = 0;
  int is_vip = 0;
  String video_hls_url = '';
  bool is_unlock = false;
  bool is_ad_unlock = false;
  int subscription_price = 0;
  int special_discount_type = 0;
  int special_discount_price = 0;
  int special_discount_end_time = 0;

  MediaChapterModel();
  MediaChapterModel.fromJson(Map<String, dynamic> map) {
    chapter_id = map['chapter_id'] ?? 0;
    chapter_title = map['chapter_title'] ?? '';
    theater_id = map['theater_id'] ?? 0;
    price = map['price'] ?? 0;
    video_url = map['video_url'] ?? '';
    cover_img = map['cover_img'] ?? '';
    like_amount = map['like_amount'] ?? 0;
    is_vip = map['is_vip'] ?? 0;
    video_hls_url = map['video_hls_url'] ?? '';
    is_unlock = (map['is_unlock'] ?? 0) == 1;
    is_ad_unlock = (map['is_ad_unlock'] ?? 0) == 1;
    subscription_price = map['subscription_price'] ?? 0;
    special_discount_type = map['special_discount_type'] ?? 0;
    special_discount_price = map['special_discount_price'] ?? 0;
    special_discount_end_time = map['special_discount_end_time'] ?? 0;
  }
}
