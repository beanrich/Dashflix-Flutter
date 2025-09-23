import 'dart:ffi';

import 'package:flutter/material.dart';
import 'dart:ui';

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
                  _buildBonusSection(),
                  const SizedBox(height: 24),
                  _buildCheckInSection(),
                  const SizedBox(height: 32),
                  _buildNewUserBenefits(),
                  const SizedBox(height: 24),
                  _buildSocialRewards(),
                  const SizedBox(height: 24),
                  _buildDailyWatchingRewardsTitle(),
                  const SizedBox(height: 32),
                  _buildSpecialCheckIn(),
                  // _buildDailyProgressRewards(),
                  const SizedBox(height: 16),
                  _buildDailyTasks(),
                  const SizedBox(height: 120),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBonusSection() {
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

  Widget _buildCheckInSection() {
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
              return _buildDayCheckIn(index + 1, index == 0);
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

  Widget _buildDayCheckIn(int day, bool isActive) {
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

  Widget _buildNewUserBenefits() {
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

  Widget _buildSocialRewards() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: Column(
        children: [
          _buildSocialRewardItem(
            '2 Bonus',
            'Login with your FB/Google account.',
            Icons.login,
          ),
          const SizedBox(height: 8),
          _buildSocialRewardItem(
            '2 Bonus',
            'Thumbs up to Dashflix on Facebook.',
            Icons.thumb_up,
          ),
          const SizedBox(height: 8),
          _buildSocialRewardItem(
            '2 Bonus',
            'Follow Dashflix on Tiktok.',
            Icons.follow_the_signs,
          ),
        ],
      ),
    );
  }

  Widget _buildSocialRewardItem(
    String bonus,
    String description,
    IconData icon,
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

  Widget _buildProgressConnectionLine({required bool isActive}) {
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

  Widget _buildDailyWatchingRewardsTitle() {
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

  Widget _buildDailyTasks() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: Column(
        children: [
          _buildTaskItem('20 Points', 'Watch 1 episodes (0/1)', false),
          const SizedBox(height: 8),
          _buildTaskItem('20 Points', 'Watch 5 episodes (0/5)', false),
          const SizedBox(height: 8),
          _buildTaskItem('20 Points', 'Watch 10 episodes (0/10)', false),
          const SizedBox(height: 8),
          _buildTaskItem('20 Points', 'Watch 30 episodes (0/30)', false),
          const SizedBox(height: 8),
          _buildTaskItem('20 Points', 'Watch 50 episodes (0/50)', false),
        ],
      ),
    );
  }

  Widget _buildTaskItem(String points, String description, bool isCompleted) {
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

  Widget _buildSpecialCheckIn() {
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
              _buildBonusReward(1, false),
              _buildBonusReward(1, false),
              _buildBonusReward(2, false),
              _buildBonusReward(3, false),
              _buildBonusReward(5, true),
            ],
          ),
          const SizedBox(height: 24),
          Center(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildProgressToken(20, true),
                _buildProgressConnectionLine(isActive: true),
                _buildProgressToken(40, true),
                _buildProgressConnectionLine(isActive: true),
                _buildProgressToken(60, false),
                _buildProgressConnectionLine(isActive: true),
                _buildProgressToken(80, false),
                _buildProgressConnectionLine(isActive: true),
                _buildProgressToken(100, false),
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

  Widget _buildProgressToken(int value, bool isActive) {
    return Column(
      children: [
        Image.asset('assets/images/rewards/dashflix_token.png'),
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

  Widget _buildBonusReward(int bonus, bool isActive) {
    String bonusNumber = bonus.toString();
    String imagePath = 'assets/images/rewards/bonus$bonusNumber.png';
    return Container(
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
