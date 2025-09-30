import 'package:dashflix/models/user_provider.dart';
import 'package:dashflix/root/profile/background_top_image.dart';
import 'package:dashflix/root/reward/daily_watching_rewards_widget.dart';
import 'package:dashflix/root/reward/reward_provider.dart';
import 'package:dashflix/root/reward/reward_horizontal_cell.dart';
import 'package:dashflix/utils/colors.dart';
import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:dashflix/utils/widgets/size_32_button.dart';
import 'package:dashflix/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class RewardPage extends StatelessWidget {
  const RewardPage({super.key});

  @override
  Widget build(BuildContext context) {
    RewardProvider watchProvider = context.watch<RewardProvider>();
    RewardProvider readProvider = context.read<RewardProvider>();

    return Scaffold(
      backgroundColor: COLOR_PRIMARY,
      body: Stack(
        children: [
          BackgroundTopImage(),
          ListView(
            padding: EdgeInsets.only(
              top: MediaQuery.of(context).padding.top,
              left: 16,
              right: 16,
              bottom: 16,
            ),
            children: [
              Container(
                height: 48,
                alignment: Alignment.centerRight,
                child: Size32Button(
                  assets: 'assets/images/utils/icon_info_24.png',
                  onTap: () => readProvider.didPressedInfo(),
                ),
              ),
              SizedBox(
                height: 72,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Your Bonus:', style: inter400_12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Image.asset('assets/images/reward/icon_bonus_48.png'),
                        Text(
                          context
                              .watch<UserProvider>()
                              .bonus
                              .formatThousandsPlaceholder(),
                          style: inter700_36,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              16.heightSpace(),
              Text.rich(
                TextSpan(
                  text:
                      'We will prioritize using bonuses to unlock episodes. You have ', // Default style from parent
                  style: inter300_10,
                  children: [
                    TextSpan(
                      text: context
                          .watch<UserProvider>()
                          .bonus
                          .formatThousandsPlaceholder(),
                      style: interStyle(w700, 10, color: Color(0xFF0BE1AF)),
                    ),
                    TextSpan(
                      text: ' bonuses, which will expire in ',
                      style: inter300_10,
                    ),
                    TextSpan(
                      text: readProvider.days.toString(),
                      style: interStyle(w700, 10, color: Color(0xFF0BE1AF)),
                    ),
                    TextSpan(text: ' days', style: inter300_10),
                  ],
                ),
              ),

              // 簽到
              26.heightSpace(),
              initSignInView(watchProvider, readProvider),

              // 新用户福利
              24.heightSpace(),
              initNewUserBenefitsView(readProvider, context),

              // 每日觀看獎勵
              24.heightSpace(),
              DailyWatchingRewardsWidget(
                onTap: (index) => readProvider.didPressedPoint(index, context),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // 簽到
  Widget initSignInView(
    RewardProvider watchProvider,
    RewardProvider readProvider,
  ) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Color(0xFF2C2631),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Check In Streak: 1 Days', style: inter700_14),
          16.heightSpace(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              initDayCell(watchProvider, readProvider, 1, true, true),
              initDayCell(watchProvider, readProvider, 2, true, true),
              initDayCell(watchProvider, readProvider, 3, true, true),
              initDayCell(watchProvider, readProvider, 4, true, false),
              initDayCell(watchProvider, readProvider, 5, true, false),
              initDayCell(watchProvider, readProvider, 6, true, false),
            ],
          ),
          16.heightSpace(),
          GestureDetector(
            onTap: () => readProvider.didPressedSignIn(7),
            child: Container(
              width: double.infinity,
              height: 82,
              decoration: BoxDecoration(
                color: Colors.pink,
                borderRadius: BorderRadius.circular(8),
              ),
              clipBehavior: Clip.hardEdge,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Day 7', style: inter700_12),
                  8.heightSpace(),
                  Text('1 Day Pass', style: inter400_18),
                  6.heightSpace(),
                  Text('Unlock all series!', style: inter500_10),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  //
  Widget initDayCell(
    RewardProvider watchProvider,
    RewardProvider readProvider,
    int index,
    bool isEnabled,
    bool isFinished,
  ) {
    return GestureDetector(
      onTap: () => readProvider.didPressedSignIn(index),
      child: Column(
        children: [
          // Expanded(child:
          // Expanded(
          //   child:
          Container(
            // width: double.infinity,
            width: 47,
            height: 50,
            // color: Colors.red,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(4)),
            clipBehavior: Clip.hardEdge,
            child: Stack(
              children: [
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.red,
                      border: BoxBorder.all(color: Color(0xFF0BE1AF), width: 1),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          'assets/images/reward/icon_bonus_48.png',
                          width: 24,
                          height: 24,
                        ),
                        Text('+1', style: inter700_12),
                      ],
                    ),
                  ),
                ),
                if (isFinished)
                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.black.withAlpha(128),
                      ),
                      alignment: Alignment.center,
                      child: Image.asset(
                        'assets/images/utils/icon_check_fill_24.png',
                      ),
                    ),
                  ),
              ],
            ),
          ),
          // ),
          // ),
          4.heightSpace(),
          Text('Day $index', style: inter400_10),
        ],
      ),
    );
  }

  // 新用户福利
  Widget initNewUserBenefitsView(
    RewardProvider readProvider,
    BuildContext context,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('New User Benefits', style: inter500_18),
        12.heightSpace(),
        RewardHorizontalCell.bouns(
          title: '2 ${local(context).bonus}',
          description: 'Login with your FB/Google account.',
          onTap: () => readProvider.didPressedBonus(0),
        ),
        8.heightSpace(),
        RewardHorizontalCell.bouns(
          title: '2 ${local(context).bonus}',
          description: 'Thumbs up to Dashflix on Facebook.',
          isEnabled: false,
          onTap: () => readProvider.didPressedBonus(1),
        ),
        8.heightSpace(),
        RewardHorizontalCell.bouns(
          title: '2 ${local(context).bonus}',
          description: 'Follow Dashflix on Tiktok.',
          isEnabled: false,
          onTap: () => readProvider.didPressedBonus(2),
        ),
      ],
    );
  }
}
