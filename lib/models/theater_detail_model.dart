// 劇集詳情
import 'package:dashflix/models/theater_detail_s_model.dart';
import 'package:dashflix/models/theater_subscription_model.dart';
import 'package:dashflix/models/theater_subtitle_config_model.dart';

class TheaterDetailModel {
  int theaterId = 0;
  String theater_name = '';
  String tags_id = '';
  String cover_img = '';
  int last_chapter = 0;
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
  List like_list = [];
  int special_discount_en = 0;
  List<TheaterDetailSModel> chapter_list = [];
  int prefecture_type = 0;
  int popup_ad_switch = 0;
  int top_up_ad_switch = 0;
  int ad_count = 0;
  int next_ad_unlock_time = 0;
  int watch_ad_count = 0;
  int no_ad_chapter = 0;
  int next_theater_id = 0;
  Map complete_package = {};
  Map full_unlock_package = {};
  TheaterSubscriptionModel svipWeekly = TheaterSubscriptionModel();
  TheaterSubscriptionModel svipMonthly = TheaterSubscriptionModel();
  TheaterSubscriptionModel svipYearly = TheaterSubscriptionModel();
  Map svip_yearly_toast = {};
  TheaterSubtitleConfigModel subtitleConfig = TheaterSubtitleConfigModel();
  String theater_type = '';
  int recent_chapter_id = 0;

  TheaterDetailModel.fromJson(Map<String, dynamic> map) {
    theaterId = map['theater_id'] ?? 0;
    theater_name = map['theater_name'] ?? '';
    tags_id = map['tags_id'] ?? '';
    cover_img = map['cover_img'] ?? '';
    last_chapter = map['last_chapter'] ?? 0;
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
    like_list = map['like_list'] ?? [];
    special_discount_en = map['special_discount_en'] ?? 0;

    var data = map['chapter_list'] ?? [];
    for (var datum in data) {
      chapter_list.add(TheaterDetailSModel.fromJson(datum));
    }

    prefecture_type = map['prefecture_type'] ?? 0;
    popup_ad_switch = map['popup_ad_switch'] ?? 0;
    top_up_ad_switch = map['top_up_ad_switch'] ?? 0;
    ad_count = map['ad_count'] ?? 0;
    next_ad_unlock_time = map['next_ad_unlock_time'] ?? 0;
    watch_ad_count = map['watch_ad_count'] ?? 0;
    no_ad_chapter = map['no_ad_chapter'] ?? 0;
    next_theater_id = map['next_theater_id'] ?? 0;
    complete_package = map['complete_package'] ?? {};
    full_unlock_package = map['full_unlock_package'] ?? {};
    svipWeekly = TheaterSubscriptionModel.fromJson(map['svip_weekly'] ?? {});
    svipMonthly = TheaterSubscriptionModel.fromJson(map['svip_monthly'] ?? {});
    svipYearly = TheaterSubscriptionModel.fromJson(map['svip_yearly'] ?? {});
    svip_yearly_toast = map['svip_yearly_toast'] ?? {};
    subtitleConfig = TheaterSubtitleConfigModel.fromJson(
      map['subtitle_config'] ?? {},
    );

    theater_type = map['theater_type'] ?? '';
    recent_chapter_id = map['recent_chapter_id'] ?? 0;
  }
}
