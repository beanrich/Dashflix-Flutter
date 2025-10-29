import 'dart:async';

import 'package:dashflix/apis/api_interface.dart';
import 'package:dashflix/models/user_provider.dart';
import 'package:dashflix/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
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
    SmartDialog.showLoading();
    await api.doDeleteAccount();
    SmartDialog.dismiss();

    if (!context.mounted) return;
    context.read<UserProvider>().doDeviceLogin().then((_) {
      toRootPage();
    });
  }
}
