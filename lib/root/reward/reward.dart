import 'dart:ffi';

import 'package:flutter/material.dart';
import 'dart:ui';

/// 獎勵頁面主頁面
/// 包含用戶獎勵資訊、簽到系統、每日任務等功能
class RewardPage extends StatelessWidget {
  const RewardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1C1D21),
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF1C1D21), Color(0xFF1C1D21)],
              ),
            ),
          ),
          Positioned(
            left: -192,
            top: -120,
            child: Container(
              width: 480,
              height: 400,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment(-0.8, -0.6),
                  end: Alignment(0.8, 0.6),
                  colors: [
                    Colors.transparent,
                    const Color(0xFF852EFF).withValues(alpha: 0.22),
                  ],
                ),
                borderRadius: BorderRadius.circular(240),
              ),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 15.5, sigmaY: 15.5),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(240),
                  ),
                ),
              ),
            ),
          ),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withValues(alpha: 0.35),
                  const Color(0xFF1C1D21).withValues(alpha: 0.35),
                ],
              ),
            ),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 10.2, sigmaY: 10.2),
              child: Container(
                decoration: const BoxDecoration(color: Colors.transparent),
              ),
            ),
          ),
          SafeArea(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  _buildUserBonusDisplay(),
                  const SizedBox(height: 24),
                  _buildDailyCheckInCard(),
                  const SizedBox(height: 32),
                  _buildNewUserTitle(),
                  const SizedBox(height: 24),
                  _buildSocialMediaTasks(),
                  const SizedBox(height: 24),
                  _buildWatchingRewardsTitle(),
                  const SizedBox(height: 32),
                  _buildProgressRewardsCard(),
                  // _buildDailyProgressRewards(),
                  const SizedBox(height: 16),
                  _buildWatchingTasksList(),
                  const SizedBox(height: 120),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// 構建獎勵積分顯示區域
  /// 顯示用戶當前擁有的獎勵積分數量和到期時間
  Widget _buildUserBonusDisplay() {
    return SizedBox(
      width: 375,
      child: Column(
        children: [
          SizedBox(
            width: 375,
            height: 72,
            child: Stack(
              children: [
                // Your Bonus text positioned according to CSS
                Positioned(
                  left: 16,
                  top: 0,
                  child: SizedBox(
                    width: 71,
                    height: 14,
                    child: const Text(
                      'Your Bonus:',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        letterSpacing: 0.6,
                      ),
                    ),
                  ),
                ),
                // Main content group positioned according to CSS
                Positioned(
                  left: 16,
                  top: 24,
                  child: SizedBox(
                    width: 338,
                    height: 48,
                    child: Row(
                      children: [
                        // Simple icon
                        Image.asset(
                          'assets/images/rewards/star_reward_icon.png',
                          width: 48,
                          height: 48,
                          fit: BoxFit.contain,
                        ),
                        const Spacer(),
                        // Number positioned according to CSS
                        Container(
                          width: 120,
                          height: 48,
                          alignment: Alignment.centerRight,
                          child: const Text(
                            '5,678',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 36,
                              fontWeight: FontWeight.w700,
                              height: 48 / 36, // line-height: 48px
                            ),
                            textAlign: TextAlign.right,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: RichText(
              text: const TextSpan(
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 10,
                  fontWeight: FontWeight.w300,
                  height: 1.4,
                ),
                children: [
                  TextSpan(
                    text:
                        'We will prioritize using bonuses to unlock episodes. You have ',
                  ),
                  TextSpan(
                    text: '5,678',
                    style: TextStyle(
                      color: Color(0xFF0BE1AF),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  TextSpan(text: ' bonuses, which will expire in '),
                  TextSpan(
                    text: '2 days',
                    style: TextStyle(
                      color: Color(0xFF0BE1AF),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  TextSpan(text: '.'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// 構建簽到區域
  /// 包含連續簽到天數、每日簽到獎勵和第7天特殊獎勵
  Widget _buildDailyCheckInCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 18),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF2A2A2E),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Check In Streak: 1 Days',
            style: TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(6, (index) {
              return _buildSingleCheckInDay(index + 1, index == 0);
            }),
          ),
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            height: 80,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              image: const DecorationImage(
                image: AssetImage(
                  'assets/images/rewards/day_7_button_background.png',
                ),
                fit: BoxFit.cover,
              ),
            ),
            child: const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Day 7',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.5,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    '1 Day Pass',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Unlock all series!',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 10,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// 構建單個簽到日期項目
  /// [day] 簽到天數
  /// [isActive] 是否為當前活躍天數
  Widget _buildSingleCheckInDay(int day, bool isActive) {
    return Column(
      children: [
        Container(
          width: 47,
          height: 50,
          decoration: BoxDecoration(
            color: const Color(0xFF3A3A3E),
            border: Border.all(
              color: isActive
                  ? const Color(0xFF0BE1AF)
                  : const Color(0xFF6A6A6E),
              width: 2.0,
            ),
            borderRadius: BorderRadius.circular(4),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Image.asset(
                  'assets/images/rewards/star_reward_icon.png',
                  width: 20,
                  height: 20,
                  fit: BoxFit.contain,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                '+1',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Day $day',
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 9,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }

  /// 構建新用戶福利標題
  /// 顯示新用戶專屬福利的標題文字
  Widget _buildNewUserTitle() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 18),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          'New User Benefits',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  /// 構建社交媒體獎勵區域
  /// 包含Facebook、Google登入和TikTok關注等社交任務獎勵
  Widget _buildSocialMediaTasks() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: Column(
        children: [
          _buildSocialTaskItem(
            '2 Bonus',
            'Login with your FB/Google account.',
            Icons.login,
          ),
          const SizedBox(height: 8),
          _buildSocialTaskItem(
            '2 Bonus',
            'Thumbs up to Dashflix on Facebook.',
            Icons.thumb_up,
          ),
          const SizedBox(height: 8),
          _buildSocialTaskItem(
            '2 Bonus',
            'Follow Dashflix on Tiktok.',
            Icons.follow_the_signs,
          ),
        ],
      ),
    );
  }

  /// 構建單個社交媒體獎勵項目
  /// [bonus] 獎勵積分文字
  /// [description] 任務描述
  /// [icon] 顯示圖標（目前未使用）
  Widget _buildSocialTaskItem(String bonus, String description, IconData icon) {
    return Container(
      height: 72,
      decoration: BoxDecoration(
        color: const Color(0xFF2A2A2E),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            // Simple icon without effects
            Image.asset(
              'assets/images/rewards/star_reward_icon.png',
              width: 36,
              height: 36,
              fit: BoxFit.contain,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    bonus,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    description,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
            // Simple arrow button
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: const Color(0xFF852EFF),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.arrow_forward,
                color: Colors.white,
                size: 20,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 構建進度條連接線
  /// 用於連接進度點的橫線，根據狀態顯示不同顏色
  /// [isActive] true顯示綠色（已完成），false顯示灰色（未完成）
  Widget _buildProgressLine({required bool isActive}) {
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Container(
        height: 4,
        width: 35,
        decoration: BoxDecoration(
          color: isActive ? const Color(0xFF10B981) : Colors.grey,
          borderRadius: BorderRadius.circular(2),
        ),
      ),
    );
  }

  /// 構建每日觀看獎勵標題
  /// 獨立的widget，可重複使用的標題組件
  Widget _buildWatchingRewardsTitle() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: Align(
        alignment: Alignment.centerLeft,
        child: const Text(
          'Daily Watching Rewards',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  /// 構建每日觀看任務列表
  /// 顯示不同觀看次數的獎勵任務（1次、5次、10次、30次、50次）
  Widget _buildWatchingTasksList() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: Column(
        children: [
          _buildWatchingTaskItem('20 Points', 'Watch 1 episodes (0/1)', false),
          const SizedBox(height: 8),
          _buildWatchingTaskItem('20 Points', 'Watch 5 episodes (0/5)', false),
          const SizedBox(height: 8),
          _buildWatchingTaskItem(
            '20 Points',
            'Watch 10 episodes (0/10)',
            false,
          ),
          const SizedBox(height: 8),
          _buildWatchingTaskItem(
            '20 Points',
            'Watch 30 episodes (0/30)',
            false,
          ),
          const SizedBox(height: 8),
          _buildWatchingTaskItem(
            '20 Points',
            'Watch 50 episodes (0/50)',
            false,
          ),
        ],
      ),
    );
  }

  /// 構建單個任務項目
  /// [points] 獎勵積分文字
  /// [description] 任務描述和進度
  /// [isCompleted] 是否已完成（目前未使用）
  Widget _buildWatchingTaskItem(
    String points,
    String description,
    bool isCompleted,
  ) {
    return Container(
      height: 72,
      decoration: BoxDecoration(
        color: const Color(0xFF2A2A2E),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            // Simple icon without gradient background
            Image.asset('assets/images/rewards/token36.png'),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    points,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    description,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
            // Unified arrow icon
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: const Color(0xFF852EFF),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.arrow_forward,
                color: Colors.white,
                size: 20,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 構建特殊簽到區域
  /// 包含每日任務進度條、獎勵展示和額外獎勵按鈕
  Widget _buildProgressRewardsCard() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16),
      padding: EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF9911E0), Color(0xFF4464C4), Color(0xFF0BE1AF)],
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: Text(
              'Your daily tasks and extra bonus',
              textAlign: TextAlign.left,
              style: TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.76,
              ),
            ),
          ),
          const SizedBox(height: 32),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildRewardIcon(1, false),
              _buildRewardIcon(1, false),
              _buildRewardIcon(2, false),
              _buildRewardIcon(3, false),
              _buildRewardIcon(5, true),
            ],
          ),
          const SizedBox(height: 24),
          Center(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildProgressCircle(20, true),
                _buildProgressLine(isActive: true),
                _buildProgressCircle(40, true),
                _buildProgressLine(isActive: true),
                _buildProgressCircle(60, false),
                _buildProgressLine(isActive: true),
                _buildProgressCircle(80, false),
                _buildProgressLine(isActive: true),
                _buildProgressCircle(100, false),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Image.asset('assets/images/rewards/extra_bonus_button_bg.png'),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  /// 構建進度條節點
  /// 顯示進度值的圓形節點，包含代幣圖標和數值
  /// [value] 進度值（20、40、60、80、100）
  /// [isActive] 是否為已達成狀態
  Widget _buildProgressCircle(int value, bool isActive) {
    return Column(
      children: [
        Image.asset('assets/images/rewards/token24.png'),
        const SizedBox(height: 8),
        Text(
          value.toString(),
          style: TextStyle(
            color: isActive
                ? Colors.white
                : Colors.white.withValues(alpha: 0.5),
            fontSize: 10,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  /// 構建獎勵積分展示
  /// 顯示不同等級的獎勵積分圖標
  /// [bonus] 獎勵積分數量（1、2、3、5）
  /// [isActive] 是否為高亮狀態（目前未使用）
  Widget _buildRewardIcon(int bonus, bool isActive) {
    String bonusNumber = bonus.toString();
    String imagePath = 'assets/images/rewards/bonus$bonusNumber.png';
    return SizedBox(
      width: 50,
      height: 58,
      child: Image.asset(
        imagePath,
        width: 16,
        height: 16,
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) {
          // Fallback to default image if specific bonus image not found
          return Image.asset(
            'assets/images/rewards/mid_tier_reward.png',
            width: 16,
            height: 16,
            fit: BoxFit.contain,
          );
        },
      ),
    );
  }
}
