class TheaterSubscriptionModel {
  int gear_id = 0;
  String title = '';
  int gear_type = 0;
  int discount = 0;
  String amount = '';
  int discount_amount = 0;
  String marked_amount = '';
  String amount_title = '';
  String apple_id = '';
  String google_id = '';
  int current_game_currency = 0;
  int giving_game_currency = 0;
  int day_game_currency = 0;
  int last_day_game_currency = 0;
  int limit_num = 0;
  String remarks = '';
  int area_restriction = 0;
  int is_select = 0;
  int bouns_expire_days = 0;
  int svip_discount = 0;
  int discount_end_time = 0;
  // Map discount_cfg = {};
  int visible_store = 0;
  int visible_topup = 0;
  int visible_unlock = 0;
  String amount_title_new = '';
  TheaterDetailSubscriptionConfigModel discountConfig =
      TheaterDetailSubscriptionConfigModel();
  int show_alert = 0;

  TheaterSubscriptionModel();
  TheaterSubscriptionModel.fromJson(Map<String, dynamic> map) {
    gear_id = map['gear_id'] ?? 0;
    title = map['title'] ?? '';
    gear_type = map['gear_type'] ?? 0;
    discount = map['discount'] ?? 0;
    amount = map['amount'] ?? '';
    discount_amount = map['discount_amount'] ?? 0;
    marked_amount = map['marked_amount'] ?? '';
    amount_title = map['amount_title'] ?? '';
    apple_id = map['apple_id'] ?? '';
    google_id = map['google_id'] ?? '';
    current_game_currency = map['current_game_currency'] ?? 0;
    giving_game_currency = map['giving_game_currency'] ?? 0;
    day_game_currency = map['day_game_currency'] ?? 0;
    last_day_game_currency = map['last_day_game_currency'] ?? 0;
    limit_num = map['limit_num'] ?? 0;
    remarks = map['remarks'] ?? '';
    area_restriction = map['area_restriction'] ?? 0;
    is_select = map['is_select'] ?? 0;
    bouns_expire_days = map['bouns_expire_days'] ?? 0;
    svip_discount = map['svip_discount'] ?? 0;
    discount_end_time = map['discount_end_time'] ?? 0;
    // discount_cfg = {};
    visible_store = map['visible_store'] ?? 0;
    visible_topup = map['visible_topup'] ?? 0;
    visible_unlock = map['visible_unlock'] ?? 0;
    amount_title_new = map['amount_title_new'] ?? '';
    discountConfig = TheaterDetailSubscriptionConfigModel.fromJson(
      map['discount_cfg_v2'] ?? {},
    );
    show_alert = map['show_alert'] ?? 0;
  }
}

class TheaterDetailSubscriptionConfigModel {
  int display = 0;
  int amount = 0;
  int discountAmount = 0;
  int markedAmount = 0;

  TheaterDetailSubscriptionConfigModel();
  TheaterDetailSubscriptionConfigModel.fromJson(Map<String, dynamic> map) {
    display = map['display'] ?? 0;
    amount = map['amount'] ?? 0;
    discountAmount = map['discountAmount'] ?? 0;
    markedAmount = map['marked_amount'] ?? 0;
  }
}
