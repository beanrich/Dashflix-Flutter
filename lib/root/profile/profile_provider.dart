import 'package:dashflix/models/user_provider.dart';
import 'package:dashflix/root/profile/feedback/feedback_page.dart';
import 'package:dashflix/root/profile/feedback/feedback_provider.dart';
import 'package:dashflix/root/profile/inbox/inbox_page.dart';
import 'package:dashflix/root/profile/inbox/inbox_provider.dart';
import 'package:dashflix/root/profile/my_account/my_account_page.dart';
import 'package:dashflix/root/profile/my_account/my_account_provider.dart';
import 'package:dashflix/root/profile/my_list/my_list_page.dart';
import 'package:dashflix/root/profile/my_list/my_list_provider.dart';
import 'package:dashflix/root/profile/setting/setting_page.dart';
import 'package:dashflix/root/profile/setting/setting_provider.dart';
import 'package:dashflix/root/profile/login/login_page.dart';
import 'package:dashflix/root/profile/login/login_provider.dart';
import 'package:dashflix/root/profile/version_info_page.dart';
import 'package:dashflix/root/profile/watch_history/watch_history_page.dart';
import 'package:dashflix/root/profile/watch_history/watch_history_provider.dart';
import 'package:dashflix/root/root_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get_core/get_core.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:provider/provider.dart';

class ProfileProvider extends ChangeNotifier {
  //
  // 已切換到當前分頁
  void didSwitchToCurrentTab(BuildContext context) {
    userReadProvider(context).updateUserInformation();
  }

  // 點擊: UID
  void didPressedUID(BuildContext context) async {
    String text = userReadProvider(context).uid;

    await Clipboard.setData(ClipboardData(text: text));

    Fluttertoast.showToast(msg: '已複製到剪貼板');
  }

  // 點擊: 登錄
  void didPressedSignIn() {
    Get.to(
      ChangeNotifierProvider(
        create: (context) => LoginProvider(),
        child: LoginPage(),
      ),
    );
  }

  // 點擊: 個人信息
  void didPressedDetail() {
    Get.to(
      ChangeNotifierProvider(
        create: (_) => MyAccountProvider(),
        child: MyAccountPage(),
      ),
    );
  }

  // 點擊: 充值
  void didPressedTopUp(BuildContext context) {
    context.read<RootProvider>().didPressedAt(3);
  }

  // 點擊: 觀影歷史
  void didPressedWatchHistory() {
    Get.to(
      ChangeNotifierProvider(
        create: (context) => WatchHistoryProvider(),
        child: WatchHistoryPage(),
      ),
    );
  }

  // 點擊: 我的清單
  void didPressedMyList(BuildContext context) async {
    Get.to(
      ChangeNotifierProvider(
        create: (context) => MyListProvider(),
        child: MyListPage(),
      ),
    );
  }

  // 點擊: 反饋
  void didPressedFeedback(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return ChangeNotifierProvider(
          create: (_) => FeedbackProvider(),
          child: FeedbackPage(),
        );
      },
    );
  }

  // 點擊: 郵箱
  void didPressedInbox() {
    Get.to(
      ChangeNotifierProvider(
        create: (_) => InboxProvider(),
        child: InboxPage(),
      ),
    );
  }

  // 點擊: 設置
  void didPressedSetting() {
    Get.to(
      ChangeNotifierProvider(
        create: (_) => SettingProvider(),
        child: SettingPage(),
      ),
    );
  }

  // 點擊: 版本訊息
  void didPressedVersionInfo() {
    Get.to(VersionInfoPage());
  }
}
