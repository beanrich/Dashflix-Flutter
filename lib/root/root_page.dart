import 'package:dashflix/root/root_provider.dart';
import 'package:dashflix/utils/colors.dart';
import 'package:dashflix/root/short/short_page.dart';
import 'package:flutter/material.dart';

import 'package:dashflix/root/home/home_page.dart';
import 'package:dashflix/root/profile/profile_page.dart';
import 'package:dashflix/root/store/store_page.dart';
import 'package:dashflix/root/reward/reward.dart';
import 'package:dashflix/root/test/test.dart';
import 'package:dashflix/utils/utils.dart';
import 'package:provider/provider.dart';

class RootPage extends StatelessWidget {
  RootPage({super.key});

  final icons = [
    'navigation_bar_home',
    'navigation_bar_shorts',
    'navigation_bar_rewards',
    'navigation_bar_store',
    'navigation_bar_mine',
  ];

  final List<Widget> pages = [
    HomePage(), // 首頁
    StortPage(), // 短視頻
    RewardPage(), // 獎勵
    StorePage(), // 商店
    ProfilePage(), // 個人訊息
    TestPage(), // 測試
  ];

  @override
  Widget build(BuildContext context) {
    final pageIndex = context.watch<RootProvider>().pageIndex;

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
        onTap: (index) => context.read<RootProvider>().didPressedAt(index),
      ),
    );
  }

  // 讀取: 底部導航列的圖片
  Widget loadImage(String name, bool isSelected) {
    String suffix = isSelected ? 'purple' : 'grey';

    return Image.asset(
      'assets/images/navigation_bar/${name}_$suffix.png',
      width: 26,
      height: 26,
    );
  }
}
