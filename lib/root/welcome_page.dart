import 'package:dashflix/apis/interface.dart';
import 'package:dashflix/manager/news_manager.dart';
import 'package:dashflix/root/root.dart';
import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key});

  @override
  WelcomePageState createState() => WelcomePageState();
}

class WelcomePageState extends State<WelcomePage> {
  int stepTotal = 3;
  int stepCount = 0;

  @override
  void initState() {
    super.initState();

    init();
  }

  // 啟動初始化
  void init() async {
    await doDeviceLogin();

    stepCount += 1;

    loadData();
  }

  // 預加載數據
  void loadData() async {
    // 3007: 隱私政策
    // 3008: 用戶協議
    loadNews(newsId: '3007').then((item) {
      if (item == null) return;
      newsPrivacyPolicy = item;
      setState(() {
        stepCount += 1;
      });

      jumpToRootPage();
    });
    loadNews(newsId: '3008').then((item) {
      if (item == null) return;
      newsUserAgreement = item;
      setState(() {
        stepCount += 1;
      });
      jumpToRootPage();
    });
  }

  //
  void jumpToRootPage() {
    if (stepCount != stepTotal) return;

    Get.offAll(RootPage());
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion(
      value: SystemUiOverlayStyle.light, // 狀態列改為白色
      child: Scaffold(
        body: Stack(
          children: [
            Positioned(
              left: 0,
              top: 0,
              right: 0,
              bottom: 0,
              child: Image.asset(
                'assets/images/welcome/welcome.png',
                fit: BoxFit.fill,
              ),
            ),
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset('assets/images/logo/logo_horizontal.png'),
                  24.heightSpace(),
                  Text('Loading', style: inter400_12),
                  8.heightSpace(),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(2),
                    ),
                    clipBehavior: Clip.hardEdge,
                    child: Stack(
                      children: [
                        Container(
                          width: 144,
                          height: 4,
                          color: Colors.white.withAlpha(128),
                        ),
                        Container(
                          width:
                              (stepCount.toDouble() / stepTotal.toDouble()) *
                              144,
                          height: 4,
                          color: Colors.white,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
