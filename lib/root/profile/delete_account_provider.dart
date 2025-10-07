import 'dart:async';

import 'package:dashflix/apis/api_interface.dart';
import 'package:dashflix/models/user_provider.dart';
import 'package:dashflix/root/root_page.dart';
import 'package:dashflix/root/root_provider.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/instance_manager.dart';
import 'package:provider/provider.dart';

class DeleteAccountProvider extends ChangeNotifier {
  int seconds = 10;
  Timer? timer;

  DeleteAccountProvider() {
    // 預設倒數 10 秒
    countdownSeconds(10);
  }

  // 到計時
  void countdownSeconds(int value) {
    seconds = value;
    timer = Timer.periodic(Duration(seconds: 1), (timer) {
      seconds -= 1;
      if (seconds <= 0) timer.cancel();
      notifyListeners();
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    timer = null;
    super.dispose();
  }

  // 操作: 刪除帳號
  void didPressedDelete(BuildContext context) async {
    // 防呆: 到計時未結束
    if (seconds > 0) return;

    //
    await api.doDeleteAccount();
    if (!context.mounted) return;
    context.read<UserProvider>().doDeviceLogin().then((_) {
      Get.offAll(
        ChangeNotifierProvider(
          create: (context) => RootProvider(),
          child: RootPage(),
        ),
      );
    });
  }
}
