import 'package:dashflix/models/user_provider.dart';
import 'package:dashflix/root/root_page.dart';
import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:provider/provider.dart';

class WelcomeProvider with ChangeNotifier {
  bool isPreloadData = false;
  int stepTotal = 1;
  int stepCount = 0;

  WelcomeProvider() {
    // EasyLoading.instance
    //   ..displayDuration = const Duration(milliseconds: 2000)
    //   ..indicatorType = EasyLoadingIndicatorType.fadingCircle
    //   ..loadingStyle = EasyLoadingStyle.dark
    //   ..indicatorSize = 45.0
    //   ..radius = 10.0
    //   ..progressColor = Colors.yellow
    //   ..backgroundColor = Colors.green
    //   ..indicatorColor = Colors.yellow
    //   ..textColor = Colors.yellow
    //   ..maskColor = Colors.blue.withAlpha(128)
    //   ..maskType = EasyLoadingMaskType.custom
    //   ..userInteractions = false
    //   ..dismissOnTap = false;
  }

  // 設備登錄、預加載數據
  void preloadData(BuildContext context) {
    if (isPreloadData) return;
    isPreloadData = true;

    //
    context.read<UserProvider>().doDeviceLogin().then((_) {
      addStepCount();
    });
  }

  void addStepCount() {
    stepCount += 1;
    notifyListeners();
    jumpToRootPage();
  }

  //
  void jumpToRootPage() {
    if (stepCount != stepTotal) return;

    Get.offAll(RootPage());
  }
}
