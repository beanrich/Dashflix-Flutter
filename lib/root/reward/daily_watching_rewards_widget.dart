import 'package:dashflix/root/reward/reward_horizontal_cell.dart';
import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/extension/text.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:flutter/material.dart';

class DailyWatchingRewardsWidget extends StatelessWidget {
  final Function(int index)? onTap;

  const DailyWatchingRewardsWidget({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Daily Watching Rewards', style: inter500_18),
        12.heightSpace(),
        Container(
          height: 277,
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.amber,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Your daily tasks and extra bonus', style: inter700_14),
              24.heightSpace(),
              initColumn1View(),

              16.heightSpace(),

              // 第二列 20 ~ 100
              initColumn2View(),
              24.heightSpace(),
              initColumn3View(),
            ],
          ),
        ),
        12.heightSpace(),
        Column(
          children: [
            RewardHorizontalCell.point(
              title: '20 Points',
              description: 'Watch 1 episodes (0/1)',
              isEnabled: false,
              purpleImageAssets: 'assets/images/utils/icon_check_24.png',
              onTap: () => onTap != null ? onTap!(0) : null,
            ),
            8.heightSpace(),
            RewardHorizontalCell.point(
              title: '20 Points',
              description: 'Watch 5 episodes (0/5)',
              onTap: () => onTap != null ? onTap!(1) : null,
            ),
            8.heightSpace(),
            RewardHorizontalCell.point(
              title: '20 Points',
              description: 'Watch 10 episodes (0/10)',
              onTap: () => onTap != null ? onTap!(2) : null,
            ),
            8.heightSpace(),
            RewardHorizontalCell.point(
              title: '20 Points',
              description: 'Watch 30 episodes (0/30)',
              onTap: () => onTap != null ? onTap!(3) : null,
            ),
            8.heightSpace(),
            RewardHorizontalCell.point(
              title: '20 Points',
              description: 'Watch 50 episodes (0/50)',
              onTap: () => onTap != null ? onTap!(4) : null,
            ),
          ],
        ),
      ],
    );
  }

  //
  Widget initColumn1View() {
    return Container(
      height: 58,
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          initColumn1Cell(1, false, true),
          3.widthSpace(),
          initColumn1Cell(1, false, false),
          3.widthSpace(),
          initColumn1Cell(2, false, false),
          3.widthSpace(),
          initColumn1Cell(3, false, false),
          3.widthSpace(),
          initColumn1Cell(5, true, false),
        ],
      ),
    );
  }

  //
  Widget initColumn1Cell(int value, bool isEnabled, isFinished) {
    return Expanded(
      child: Container(
        height: 58,
        // color: Colors.green,
        child: Stack(
          children: [
            Opacity(
              opacity: isEnabled || !isFinished ? 1.0 : 0.5,
              child: Stack(
                children: [
                  Image.asset('assets/images/reward/background_card.png'),
                  Positioned(
                    left: 7,
                    top: 0,
                    child: Image.asset(
                      'assets/images/reward/icon_mid_bonus_40.png',
                    ),
                  ),
                  Positioned(
                    left: 14,
                    bottom: 6,
                    child: Text('+${value.toString()}', style: inter700_14),
                  ),
                ],
              ),
            ),

            if (isFinished)
              Image.asset('assets/images/reward/background_card_gray.png'),

            if (isFinished)
              Positioned.fill(
                child: Container(
                  alignment: Alignment.center,
                  child: Image.asset(
                    'assets/images/utils/icon_check_fill_24.png',
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  // 第二列 20 ~ 100
  Widget initColumn2View() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 33),
      child: Stack(
        children: [
          Container(
            height: 24,
            padding: EdgeInsets.symmetric(horizontal: 12),
            child: Center(
              child: Container(height: 4, color: Color(0xFF0BE1AF)),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              initCell(20),
              initCell(40),
              initCell(60),
              initCell(80),
              initCell(100),
            ],
          ),
        ],
      ),
    );
  }

  //
  Widget initCell(int value) {
    return Column(
      children: [
        Image.asset('assets/images/reward/icon_point_24.png'),
        8.heightSpace(),
        Text(value.toString(), style: inter500_10),
      ],
    );
  }

  //
  Widget initColumn3View() {
    return Container(
      height: 56,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset('assets/images/reward/icon_big_bonus_48.png'),
          8.widthSpace(),
          GradientText(
            '+5 Extra Bonus!',
            gradient: LinearGradient(
              colors: [Color(0xFF9911E0), Color(0xFF4464C4)],
              begin: AlignmentGeometry.topLeft,
              end: AlignmentGeometry.bottomRight,
            ),
            style: inter900_18,
          ),
        ],
      ),
    );
  }
}
