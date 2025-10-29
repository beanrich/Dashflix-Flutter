// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get home => '首页';

  @override
  String get shorts => '短剧';

  @override
  String get reward => '奖励';

  @override
  String get store => '商店';

  @override
  String get profile => '个人资讯';

  @override
  String get cancel => '取消';

  @override
  String get delete => '删除';

  @override
  String get user_agreement => '用户协议';

  @override
  String get privacy_policy => '隐私政策';

  @override
  String get login => '登入';

  @override
  String get logout => '登出';

  @override
  String get settings => '设定';

  @override
  String get unlock_episode => '解锁剧集';

  @override
  String get watch_history => '观看纪录';

  @override
  String get my_list => '我的片单';

  @override
  String get ep_unlock_history => '剧集解锁纪录';

  @override
  String get feedback => '客服';

  @override
  String get inbox => '收件匣';

  @override
  String get version_info => '版本信息';

  @override
  String get top_up => '充值';

  @override
  String get details => '详情';

  @override
  String get guest => '访客';

  @override
  String get sign_in => '登入';

  @override
  String get sign_out => '登出';

  @override
  String get my_account => '我的帐号';

  @override
  String get select_all => '全选';

  @override
  String minutes_ago(int value) {
    return '$value 分钟前';
  }

  @override
  String hours_ago(int value) {
    return '$value 小时前';
  }

  @override
  String days_ago(int value) {
    return '$value 天前';
  }

  @override
  String get continue_watching => '继续观看';

  @override
  String get latest_series => '最新剧集';

  @override
  String get recommended => '推荐给您';

  @override
  String get all_rights_reserved => '版权所有';

  @override
  String get update_tip1 => '你的Dashflix目前已是最新版本啰';

  @override
  String get go_on => '继续';

  @override
  String get visitor => '访客';

  @override
  String get bonus => 'Bonus';

  @override
  String get results => '个结果';

  @override
  String get feedback_tip1 => '我们想听听您的意见！';

  @override
  String get feedback_tip2 => '如果您对我们的应用程序有任何问题或意见，\n请写信给我们';

  @override
  String get feedback_tip3 => '我们将尽快回复。';

  @override
  String get or => '或';

  @override
  String get clear => '清除';

  @override
  String get delete_account => '删除账号';

  @override
  String delete_account_count(int count) {
    return '删除账号 ($count秒)';
  }

  @override
  String get enable_push_notifications => '启用推播';

  @override
  String get my_plan => '我的方案';

  @override
  String get store_tip1 => '解锁所有系列！';

  @override
  String get store_tip2 => '找到您的完美计划';

  @override
  String get store_tip3 => '自动续订，随时取消';

  @override
  String get store_tip4 => '要更改计划，请先在 Google Play 中取消您当前的订阅。';

  @override
  String get store_tip5 => '要更改计划，请先在 Apple Store 中取消您当前的订阅。';

  @override
  String get store_tip6 => '解锁无限集数';

  @override
  String get store_tip7 => '当前设备不支持购买';

  @override
  String get store_tip8 => '未找到此商品';

  @override
  String get weekly_pass => '周票';

  @override
  String get monthly_pass => '月票';

  @override
  String get annual_pass => '年票';

  @override
  String get renewal_data_at => '自动更新于';

  @override
  String get information => '信息';

  @override
  String get congratulations => '恭喜!';

  @override
  String subscription_success_tip(String name) {
    return '您已成功购买$name。\n\n续订日期为';
  }

  @override
  String get confirm => '确认';

  @override
  String get episodes => '剧集';

  @override
  String watch_all_n_episodes(int count) {
    return '观看全部 $count 个剧集';
  }

  @override
  String get more_like_this => '更多类似剧集';

  @override
  String episode_n_unlock_price(int count) {
    return '第 $count 集解锁价格';
  }

  @override
  String get your_bonus => '你的 Bonus';

  @override
  String get unlock_now => '立即解锁';

  @override
  String get unlock_episode_tip1 => 'Dashflix 将优先使用奖励来解锁剧集。';

  @override
  String get unlock_episode_tip2 => '自动解锁下一集';

  @override
  String unlock_episode_tip3(int ad_count, int unlock_count) {
    return '观看 $ad_count 个广告并解锁 $unlock_count 集';
  }

  @override
  String get search_tip => '搜索戏剧、演员...';

  @override
  String get activation_code => '激活码';

  @override
  String get activation_code_tip => '请输入激活码';

  @override
  String get submit => '提交';

  @override
  String get quit => '离开';

  @override
  String upgrade_tip1(String split) {
    return '有新版本$split可用';
  }

  @override
  String get upgrade_tip2 => '您的 Dashflix 是最新版本';

  @override
  String get upgrade_now => '立即更新';

  @override
  String get continue_with_facebook => '脸书登录';

  @override
  String get continue_with_apple => '苹果登录';

  @override
  String get continue_with_google => '谷歌登录';

  @override
  String get pull_down_refresh => '下拉刷新';

  @override
  String get refreshing => '刷新中';

  @override
  String get release_to_refresh => '释放以刷新';

  @override
  String get refresh_completed => '刷新完成!';

  @override
  String get loading => '加载中';

  @override
  String get delete_account_tip => '同意协议';

  @override
  String get top_up_history => '充值纪录';

  @override
  String get auto_unlock_history => '自动解锁纪录';

  @override
  String get bonus_acquisition_history => '奖金获取纪录';

  @override
  String get no_data => '没有数据';

  @override
  String get clear_cache => '清除缓存';

  @override
  String get just => '刚刚';

  @override
  String get update_now => '立即更新';

  @override
  String get unlock_tip => '中间的故事很精彩，千万不要错过！';

  @override
  String get one_day_pass => '1天订阅';

  @override
  String get dashflix_pass => '特殊通行证';

  @override
  String get close => '关闭';

  @override
  String seconds(int value) {
    return '$value秒';
  }

  @override
  String incorrect_link(String value) {
    return '链接有误: $value';
  }

  @override
  String get ad_tip1 => '播放失败，请稍后再试。';

  @override
  String get search_history => '搜索历史';

  @override
  String get dramas_on_trend => '热门影集';

  @override
  String get add_to_favorites => '添加收藏';

  @override
  String get unfavorite => '取消收藏';
}

/// The translations for Chinese, using the Han script (`zh_Hans`).
class AppLocalizationsZhHans extends AppLocalizationsZh {
  AppLocalizationsZhHans() : super('zh_Hans');

  @override
  String get home => '首页';

  @override
  String get shorts => '短剧';

  @override
  String get reward => '奖励';

  @override
  String get store => '商店';

  @override
  String get profile => '个人资讯';

  @override
  String get cancel => '取消';

  @override
  String get delete => '删除';

  @override
  String get user_agreement => '用户协议';

  @override
  String get privacy_policy => '隐私政策';

  @override
  String get login => '登入';

  @override
  String get logout => '登出';

  @override
  String get settings => '设定';

  @override
  String get unlock_episode => '解锁剧集';

  @override
  String get watch_history => '观看纪录';

  @override
  String get my_list => '我的片单';

  @override
  String get ep_unlock_history => '剧集解锁纪录';

  @override
  String get feedback => '客服';

  @override
  String get inbox => '收件匣';

  @override
  String get version_info => '版本信息';

  @override
  String get top_up => '充值';

  @override
  String get details => '详情';

  @override
  String get guest => '访客';

  @override
  String get sign_in => '登入';

  @override
  String get sign_out => '登出';

  @override
  String get my_account => '我的帐号';

  @override
  String get select_all => '全选';

  @override
  String minutes_ago(int value) {
    return '$value 分钟前';
  }

  @override
  String hours_ago(int value) {
    return '$value 小时前';
  }

  @override
  String days_ago(int value) {
    return '$value 天前';
  }

  @override
  String get continue_watching => '继续观看';

  @override
  String get latest_series => '最新剧集';

  @override
  String get recommended => '推荐给您';

  @override
  String get all_rights_reserved => '版权所有';

  @override
  String get update_tip1 => '你的Dashflix目前已是最新版本啰';

  @override
  String get go_on => '继续';

  @override
  String get visitor => '访客';

  @override
  String get bonus => 'Bonus';

  @override
  String get results => '个结果';

  @override
  String get feedback_tip1 => '我们想听听您的意见！';

  @override
  String get feedback_tip2 => '如果您对我们的应用程序有任何问题或意见，\n请写信给我们';

  @override
  String get feedback_tip3 => '我们将尽快回复。';

  @override
  String get or => '或';

  @override
  String get clear => '清除';

  @override
  String get delete_account => '删除账号';

  @override
  String delete_account_count(int count) {
    return '删除账号 ($count秒)';
  }

  @override
  String get enable_push_notifications => '启用推播';

  @override
  String get my_plan => '我的方案';

  @override
  String get store_tip1 => '解锁所有系列！';

  @override
  String get store_tip2 => '找到您的完美计划';

  @override
  String get store_tip3 => '自动续订，随时取消';

  @override
  String get store_tip4 => '要更改计划，请先在 Google Play 中取消您当前的订阅。';

  @override
  String get store_tip5 => '要更改计划，请先在 Apple Store 中取消您当前的订阅。';

  @override
  String get store_tip6 => '解锁无限集数';

  @override
  String get store_tip7 => '当前设备不支持购买';

  @override
  String get store_tip8 => '未找到此商品';

  @override
  String get weekly_pass => '周票';

  @override
  String get monthly_pass => '月票';

  @override
  String get annual_pass => '年票';

  @override
  String get renewal_data_at => '自动更新于';

  @override
  String get information => '信息';

  @override
  String get congratulations => '恭喜!';

  @override
  String subscription_success_tip(String name) {
    return '您已成功购买$name。\n\n续订日期为';
  }

  @override
  String get confirm => '确认';

  @override
  String get episodes => '剧集';

  @override
  String watch_all_n_episodes(int count) {
    return '观看全部 $count 个剧集';
  }

  @override
  String get more_like_this => '更多类似剧集';

  @override
  String episode_n_unlock_price(int count) {
    return '第 $count 集解锁价格';
  }

  @override
  String get your_bonus => '你的 Bonus';

  @override
  String get unlock_now => '立即解锁';

  @override
  String get unlock_episode_tip1 => 'Dashflix 将优先使用奖励来解锁剧集。';

  @override
  String get unlock_episode_tip2 => '自动解锁下一集';

  @override
  String unlock_episode_tip3(int ad_count, int unlock_count) {
    return '观看 $ad_count 个广告并解锁 $unlock_count 集';
  }

  @override
  String get search_tip => '搜索戏剧、演员...';

  @override
  String get activation_code => '激活码';

  @override
  String get activation_code_tip => '请输入激活码';

  @override
  String get submit => '提交';

  @override
  String get quit => '离开';

  @override
  String upgrade_tip1(String split) {
    return '有新版本$split可用';
  }

  @override
  String get upgrade_tip2 => '您的 Dashflix 是最新版本';

  @override
  String get upgrade_now => '立即更新';

  @override
  String get continue_with_facebook => '脸书登录';

  @override
  String get continue_with_apple => '苹果登录';

  @override
  String get continue_with_google => '谷歌登录';

  @override
  String get pull_down_refresh => '下拉刷新';

  @override
  String get refreshing => '刷新中';

  @override
  String get release_to_refresh => '释放以刷新';

  @override
  String get refresh_completed => '刷新完成!';

  @override
  String get loading => '加载中';

  @override
  String get delete_account_tip => '同意协议';

  @override
  String get top_up_history => '充值纪录';

  @override
  String get auto_unlock_history => '自动解锁纪录';

  @override
  String get bonus_acquisition_history => '奖金获取纪录';

  @override
  String get no_data => '没有数据';

  @override
  String get clear_cache => '清除缓存';

  @override
  String get just => '刚刚';

  @override
  String get update_now => '立即更新';

  @override
  String get unlock_tip => '中间的故事很精彩，千万不要错过！';

  @override
  String get one_day_pass => '1天订阅';

  @override
  String get dashflix_pass => '特殊通行证';

  @override
  String get close => '关闭';

  @override
  String seconds(int value) {
    return '$value秒';
  }

  @override
  String incorrect_link(String value) {
    return '链接有误: $value';
  }

  @override
  String get ad_tip1 => '播放失败，请稍后再试。';

  @override
  String get search_history => '搜索历史';

  @override
  String get dramas_on_trend => '热门影集';

  @override
  String get add_to_favorites => '添加收藏';

  @override
  String get unfavorite => '取消收藏';
}

/// The translations for Chinese, using the Han script (`zh_Hant`).
class AppLocalizationsZhHant extends AppLocalizationsZh {
  AppLocalizationsZhHant() : super('zh_Hant');

  @override
  String get home => '首頁';

  @override
  String get shorts => '短劇';

  @override
  String get reward => '獎勵';

  @override
  String get store => '商店';

  @override
  String get profile => '個人資訊';

  @override
  String get cancel => '取消';

  @override
  String get delete => '刪除';

  @override
  String get user_agreement => '用戶協議';

  @override
  String get privacy_policy => '隱私政策';

  @override
  String get login => '登入';

  @override
  String get logout => '登出';

  @override
  String get settings => '設定';

  @override
  String get unlock_episode => '解鎖劇集';

  @override
  String get watch_history => '觀看紀錄';

  @override
  String get my_list => '我的片單';

  @override
  String get ep_unlock_history => '劇集解鎖紀錄';

  @override
  String get feedback => '客服';

  @override
  String get inbox => '收件匣';

  @override
  String get version_info => '版本信息';

  @override
  String get top_up => '充值';

  @override
  String get details => '詳情';

  @override
  String get guest => '訪客';

  @override
  String get sign_in => '登入';

  @override
  String get sign_out => '登出';

  @override
  String get my_account => '我的帳號';

  @override
  String get select_all => '全選';

  @override
  String minutes_ago(int value) {
    return '$value 分鐘前';
  }

  @override
  String hours_ago(int value) {
    return '$value 小時前';
  }

  @override
  String days_ago(int value) {
    return '$value 天前';
  }

  @override
  String get continue_watching => '繼續觀看';

  @override
  String get latest_series => '最新劇集';

  @override
  String get recommended => '推薦給您';

  @override
  String get all_rights_reserved => '版權所有';

  @override
  String get update_tip1 => '你的Dashflix目前已是最新版本囉';

  @override
  String get go_on => '繼續';

  @override
  String get visitor => '訪客';

  @override
  String get bonus => 'Bonus';

  @override
  String get results => '個結果';

  @override
  String get feedback_tip1 => '我們想聽聽您的意見！';

  @override
  String get feedback_tip2 => '如果您對我們的應用程序有任何問題或意見，\n請寫信給我們';

  @override
  String get feedback_tip3 => '我们将尽快回复。';

  @override
  String get or => '或';

  @override
  String get clear => '清除';

  @override
  String get delete_account => '刪除賬號';

  @override
  String delete_account_count(int count) {
    return '刪除賬號 ($count秒)';
  }

  @override
  String get enable_push_notifications => '啟用推播';

  @override
  String get my_plan => '我的方案';

  @override
  String get store_tip1 => '解鎖所有系列！';

  @override
  String get store_tip2 => '找到您的完美計劃';

  @override
  String get store_tip3 => '自動續訂，隨時取消';

  @override
  String get store_tip4 => '要更改計劃，請先在 Google Play 中取消您當前的訂閱。';

  @override
  String get store_tip5 => '要更改計劃，請先在 Apple Store 中取消您當前的訂閱。';

  @override
  String get store_tip6 => '解鎖無限集數';

  @override
  String get store_tip7 => '當前設備不支持購買';

  @override
  String get store_tip8 => '未找到此商品';

  @override
  String get weekly_pass => '週票';

  @override
  String get monthly_pass => '月票';

  @override
  String get annual_pass => '年票';

  @override
  String get renewal_data_at => '自動更新於';

  @override
  String get information => '資訊';

  @override
  String get congratulations => '恭喜!';

  @override
  String subscription_success_tip(String name) {
    return '您已成功購買$name。\n\n續訂日期為';
  }

  @override
  String get confirm => '確認';

  @override
  String get episodes => '劇集';

  @override
  String watch_all_n_episodes(int count) {
    return '觀看全部 $count 個劇集';
  }

  @override
  String get more_like_this => '更多類似劇集';

  @override
  String episode_n_unlock_price(int count) {
    return '第 $count 集解鎖價格';
  }

  @override
  String get your_bonus => '你的 Bonus';

  @override
  String get unlock_now => '立即解鎖';

  @override
  String get unlock_episode_tip1 => 'Dashflix 將優先使用獎勵來解鎖劇集。';

  @override
  String get unlock_episode_tip2 => '自動解鎖下一集';

  @override
  String unlock_episode_tip3(int ad_count, int unlock_count) {
    return '觀看 $ad_count 個廣告並解鎖 $unlock_count 集';
  }

  @override
  String get search_tip => '搜索戲劇、演員...';

  @override
  String get activation_code => '激活碼';

  @override
  String get activation_code_tip => '請輸入激活碼';

  @override
  String get submit => '提交';

  @override
  String get quit => '離開';

  @override
  String upgrade_tip1(String split) {
    return '有新版本$split可用';
  }

  @override
  String get upgrade_tip2 => '您的 Dashflix 是最新版本';

  @override
  String get upgrade_now => '立即更新';

  @override
  String get continue_with_facebook => '臉書登錄';

  @override
  String get continue_with_apple => '蘋果登錄';

  @override
  String get continue_with_google => '谷歌登錄';

  @override
  String get pull_down_refresh => '下拉刷新';

  @override
  String get refreshing => '刷新中';

  @override
  String get release_to_refresh => '釋放以刷新';

  @override
  String get refresh_completed => '刷新完成!';

  @override
  String get loading => '加載中';

  @override
  String get delete_account_tip => '同意協議';

  @override
  String get top_up_history => '充值紀錄';

  @override
  String get auto_unlock_history => '自動解鎖紀錄';

  @override
  String get bonus_acquisition_history => '獎金獲取紀錄';

  @override
  String get no_data => '沒有數據';

  @override
  String get clear_cache => '清除緩存';

  @override
  String get just => '剛剛';

  @override
  String get update_now => '立即更新';

  @override
  String get unlock_tip => '中間的故事很精彩，千萬不要錯過！';

  @override
  String get one_day_pass => '1天訂閱';

  @override
  String get dashflix_pass => '特殊通行證';

  @override
  String get close => '關閉';

  @override
  String seconds(int value) {
    return '$value秒';
  }

  @override
  String incorrect_link(String value) {
    return '鏈接有誤: $value';
  }

  @override
  String get ad_tip1 => '播放失敗，請稍後再試。';

  @override
  String get search_history => '搜索歷史';

  @override
  String get dramas_on_trend => '熱門影集';

  @override
  String get add_to_favorites => '添加收藏';

  @override
  String get unfavorite => '取消收藏';
}
