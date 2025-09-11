import 'package:dashflix/apis/interface.dart';
import 'package:dashflix/utils/colors.dart';
import 'package:dashflix/root/shorts/shorts.dart';
import 'package:flutter/material.dart';

import 'package:dashflix/root/home/home.dart';
import 'package:dashflix/root/profile/profile.dart';
import 'package:dashflix/root/store/store.dart';
import 'package:dashflix/root/reward/reward.dart';
import 'package:dashflix/root/test/test.dart';
import 'package:dashflix/utils/utils.dart';

class RootPage extends StatefulWidget {
  const RootPage({super.key});

  @override
  RootPageState createState() => RootPageState();
}

class RootPageState extends State<RootPage> {
  bool didInit = false;
  int pageIndex = 0;

  final List<Widget> pages = [
    HomePage(), // 首頁
    StortsPage(), // 短視頻
    RewardPage(), // 獎勵
    StorePage(), // 商店
    ProfilePage(), // 個人訊息
    TestPage(), // 測試
  ];

  final icons = [
    'navigation_bar_home',
    'navigation_bar_shorts',
    'navigation_bar_rewards',
    'navigation_bar_store',
    'navigation_bar_mine',
  ];

  @override
  Widget build(BuildContext context) {
    init();

    return Scaffold(
      backgroundColor: COLOR_PRIMARY,
      body: pages.elementAt(pageIndex),
      bottomNavigationBar: BottomNavigationBar(
        showSelectedLabels: true,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Color(0xFF852EFF),
        unselectedItemColor: Colors.white,
        backgroundColor: COLOR_PRIMARY,
        items: [
          BottomNavigationBarItem(
            icon: loadImage(icons[0], pageIndex == 0),
            label: local(context).home,
          ),
          BottomNavigationBarItem(
            icon: loadImage(icons[1], pageIndex == 1),
            label: local(context).shorts,
          ),
          BottomNavigationBarItem(
            icon: loadImage(icons[2], pageIndex == 2),
            label: local(context).reward,
          ),
          BottomNavigationBarItem(
            icon: loadImage(icons[3], pageIndex == 3),
            label: local(context).store,
          ),
          BottomNavigationBarItem(
            icon: loadImage(icons[4], pageIndex == 4),
            label: local(context).profile,
          ),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Test'),
        ],
        currentIndex: pageIndex,
        onTap: didPressedAt,
      ),
    );
  }

  Widget loadImage(String name, bool isSelected) {
    String suffix = isSelected ? '_purple.png' : '_grey.png';

    return Image.asset(
      'assets/images/navigation_bar/$name$suffix',
      width: 26,
      height: 26,
    );
  }

  // 啟動初始化
  void init() {
    if (didInit) return;

    doDeviceLogin();
    didInit = true;
  }

  // 點擊: 底部分頁
  void didPressedAt(int index) {
    setState(() {
      pageIndex = index;
    });
  }
}
