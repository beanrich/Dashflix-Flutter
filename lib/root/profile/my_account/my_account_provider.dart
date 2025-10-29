import 'package:dashflix/apis/api_interface.dart';
import 'package:dashflix/models/user_provider.dart';
import 'package:dashflix/root/profile/auto_unlock_history/auto_unlock_history_page.dart';
import 'package:dashflix/root/profile/auto_unlock_history/auto_unlock_history_provider.dart';
import 'package:dashflix/root/profile/bonus_acquisition_history/bonus_acquisition_history_page.dart';
import 'package:dashflix/root/profile/bonus_acquisition_history/bonus_acquisition_history_provider.dart';
import 'package:dashflix/root/profile/dialog/activation_code_dialog.dart';
import 'package:dashflix/root/profile/episode_unlock_history/episode_unlock_history_page.dart';
import 'package:dashflix/root/profile/episode_unlock_history/episode_unlock_history_provider.dart';
import 'package:dashflix/root/profile/top_up_history/top_up_history_page.dart';
import 'package:dashflix/root/profile/top_up_history/top_up_history_provider.dart';
import 'package:dashflix/root/store/store_page.dart';
import 'package:dashflix/root/store/store_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/src/change_notifier_provider.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/utils.dart';

class MyAccountProvider extends ChangeNotifier {
  // 點擊: 激活碼
  void didPressedActivationCode(BuildContext context) {
    Get.bottomSheet(
      ActivationCodeDialog(
        didPressedSubmit: (text) async {
          SmartDialog.showLoading();
          var isSuccessed = await api.doRedemption(text);
          SmartDialog.dismiss();

          // 防呆: 兌換失敗
          if (!isSuccessed) return;

          // 兌換成功流程
          Get.back();
          Fluttertoast.showToast(msg: '兑换成功');

          if (context.mounted) {
            userReadProvider(context).updateUserInformation();
          }
        },
      ),
    );
  }

  // 點擊: 充值
  void didPressedTopUp() {
    Get.to(
      ChangeNotifierProvider.value(
        value: StoreProvider(showBack: true),
        child: StorePage(),
      ),
    );
  }

  // 點擊: 充值紀錄
  void didPressedTopUpHistory() {
    Get.to(
      ChangeNotifierProvider(
        create: (context) => TopUpHistoryProvider(),
        child: TopUpHistoryPage(),
      ),
    );
  }

  // 點擊: 劇集解鎖紀錄
  void didPressedEpisodeUnlockHistory() {
    Get.to(
      ChangeNotifierProvider(
        create: (context) => EpisodeUnlockHistoryProvider(),
        child: EpisodeUnlockHistoryPage(),
      ),
    );
  }

  // 點擊: 自動解鎖紀錄
  void didPressedAutoUnlockHistory() {
    Get.to(
      ChangeNotifierProvider(
        create: (context) => AutoUnlockHistoryProvider(),
        child: AutoUnlockHistoryPage(),
      ),
    );
  }

  // 點擊: 獎金領取紀錄
  void didPressedBonusHistory() {
    Get.to(
      ChangeNotifierProvider(
        create: (context) => BonusAcquisitionHistoryProvider(),
        child: BonusAcquisitionHistoryPage(),
      ),
    );
  }
}
