class MediaChapterModel {
  int price = 0;
  int chapter_id = 0;
  String chapter_title = '';
  String video_url = '';
  String video_hls_url = '';
  int is_vip = 0;
  int like_amount = 0;
  int theater_id = 0;
  int is_unlock = 0; // 0: 待解鎖, 1: 已解鎖
  int is_ad_unlock = 0; // 沒用到

  MediaChapterModel();
  MediaChapterModel.fromJson(Map<String, dynamic> map) {
    price = map['price'] ?? 0;
    chapter_id = map['chapter_id'] ?? 0;
    chapter_title = map['chapter_title'] ?? '';
    video_url = map['video_url'] ?? '';
    video_hls_url = map['video_hls_url'] ?? '';
    is_vip = map['is_vip'] ?? 0;
    like_amount = map['like_amount'] ?? 0;
    theater_id = map['theater_id'] ?? 0;
    is_unlock = map['is_unlock'] ?? 0;
    is_ad_unlock = map['is_ad_unlock'] ?? 0;
  }
}
