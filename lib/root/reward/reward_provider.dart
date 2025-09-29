import 'package:dashflix/root/root_page.dart';
import 'package:dashflix/root/root_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class RewardProvider extends ChangeNotifier {
  int signedInDays = 4; // 已簽到天數
  // int bonusCount = 5678;
  int days = 2;

  // 點擊: 右上角的驚嘆號
  void didPressedInfo() {
    print('didPressedInfo');
  }

  // 點擊: 簽到
  void didPressedSignIn(int days) {
    print(days);
  }

  // 點擊: Bonus
  void didPressedBonus(int index) {
    print('didPressedBonus $index');
  }

  // 點擊: Point
  void didPressedPoint(int index, BuildContext context) {
    print('didPressedPoint $index');

    context.read<RootProvider>().changePage(0);
  }
}
