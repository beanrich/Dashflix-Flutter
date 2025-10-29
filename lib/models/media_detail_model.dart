import 'package:dashflix/models/media_chapter_model.dart';
import 'package:dashflix/models/media_privilege_model.dart';
import 'package:dashflix/models/theater_subtitle_config_model.dart';

class MediaDetailModel {
  int theater_id = 0;
  String theater_name = '';
  String tags_id = '';
  String cover_img = '';
  String intro = '';
  int last_chapter = 0;
  String key_words = '';
  int is_close_ad_unlock = 0;
  int vip_chapter = 0;
  int price = 0;
  int collect_amount = 0;
  int tag_color = 0;
  String tag_title = '';
  int subscription_discount = 0;
  int discount_start_time = 0;
  int discount_end_time = 0;
  String source_host = '';
  int subscription_discount_en = 0;
  int is_collect = 0;
  int auto_unlock = 0;
  // "like_list": [],
  int special_discount_en = 0;
  int prefecture_type = 0;
  int popup_ad_switch = 0;
  int top_up_ad_switch = 0;
  int ad_count = 0;
  int next_ad_unlock_time = 0;
  int watch_ad_count = 0;
  int no_ad_chapter = 0;
  int next_theater_id = 0;
  // "complete_package": {},
  // "full_unlock_package": {},
  MediaPrivilegeModel svip_weekly = MediaPrivilegeModel();
  MediaPrivilegeModel svip_monthly = MediaPrivilegeModel();
  MediaPrivilegeModel svip_yearly = MediaPrivilegeModel();
  MediaPrivilegeModel svip_yearly_toast = MediaPrivilegeModel();
  TheaterSubtitleConfigModel subtitle_config = TheaterSubtitleConfigModel();
  String theater_type = '';
  int recent_chapter_id = 0;
  int play_count = 0;
  String theater_info = '';

  //
  List<MediaChapterModel> chapter_list = [];

  //
  MediaDetailModel();
  MediaDetailModel.fromJson(Map<String, dynamic> map) {
    dynamic data;

    theater_id = map['theater_id'] ?? 0;
    theater_name = map['theater_name'] ?? '';
    tags_id = map['tags_id'] ?? '';
    cover_img = map['cover_img'] ?? '';
    intro = map['intro'] ?? '';
    last_chapter = map['last_chapter'] ?? 0;
    key_words = map['key_words'] ?? '';
    is_close_ad_unlock = map['is_close_ad_unlock'] ?? 0;
    vip_chapter = map['vip_chapter'] ?? 0;
    price = map['price'] ?? 0;
    collect_amount = map['collect_amount'] ?? 0;
    tag_color = map['tag_color'] ?? 0;
    tag_title = map['tag_title'] ?? '';
    subscription_discount = map['subscription_discount'] ?? 0;
    discount_start_time = map['discount_start_time'] ?? 0;
    discount_end_time = map['discount_end_time'] ?? 0;
    source_host = map['source_host'] ?? '';
    subscription_discount_en = map['subscription_discount_en'] ?? 0;
    is_collect = map['is_collect'] ?? 0;
    auto_unlock = map['auto_unlock'] ?? 0;
    // "like_list": [],
    special_discount_en = map['special_discount_en'] ?? 0;

    // data = map['chapter_list'] ?? [];
    // for (var datum in data) {
    //   chapter_list.add(MediaChapterModel.fromJson(datum));
    // }

    prefecture_type = map['prefecture_type'] ?? 0;
    popup_ad_switch = map['popup_ad_switch'] ?? 0;
    top_up_ad_switch = map['top_up_ad_switch'] ?? 0;
    ad_count = map['ad_count'] ?? 0;
    next_ad_unlock_time = map['next_ad_unlock_time'] ?? 0;
    watch_ad_count = map['watch_ad_count'] ?? 0;
    no_ad_chapter = map['no_ad_chapter'] ?? 0;
    next_theater_id = map['next_theater_id'] ?? 0;
    // "complete_package": {},
    // "full_unlock_package": {},
    svip_weekly = MediaPrivilegeModel.fromJson(map['svip_weekly'] ?? {});
    svip_monthly = MediaPrivilegeModel.fromJson(map['svip_monthly'] ?? {});
    svip_yearly = MediaPrivilegeModel.fromJson(map['svip_yearly'] ?? {});
    svip_yearly_toast = MediaPrivilegeModel.fromJson(
      map['svip_yearly_toast'] ?? {},
    );
    subtitle_config = TheaterSubtitleConfigModel.fromJson(
      map['subtitle_config'] ?? {},
    );
    theater_type = map['theater_type'] ?? '';
    recent_chapter_id = map['recent_chapter_id'] ?? 0;
    play_count = map['play_count'] ?? 0;

    theater_info = map['theater_info'] ?? '';
  }
}
