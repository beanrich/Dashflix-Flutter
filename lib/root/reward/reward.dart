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
                colors: [
                  Color(0xFF1C1D21),
                  Color(0xFF1C1D21),
                ],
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
                decoration: const BoxDecoration(
                  color: Colors.transparent,
                ),
              ),
            ),
          ),
          SafeArea(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const SizedBox(height: 60),
                  _buildBonusSection(),
                  const SizedBox(height: 24),
                  _buildCheckInSection(),
                  const SizedBox(height: 32),
                  _buildNewUserBenefits(),
                  const SizedBox(height: 24),
                  _buildSocialRewards(),
                  const SizedBox(height: 32),
                  _buildDailyTasks(),
                  const SizedBox(height: 24),
                  _buildSpecialCheckIn(),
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
    return Container(
      width: 375,
      child: Column(
        children: [
          Container(
            width: 375,
            height: 72,
            child: Stack(
        children: [
          // Your Bonus text positioned according to CSS
          Positioned(
            left: 16,
            top: 0,
            child: Container(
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
            child: Container(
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
                        height: 48/36, // line-height: 48px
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
                  TextSpan(text: 'We will prioritize using bonuses to unlock episodes. You have '),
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
                image: AssetImage('assets/images/rewards/day_7_button_background.png'),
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
              color: isActive ? const Color(0xFF0BE1AF) : const Color(0xFF6A6A6E),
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
            'Login with your FB/Google account',
            Icons.login,
          ),
          const SizedBox(height: 8),
          _buildSocialRewardItem(
            '2 Bonus',
            'Thumbs up to Dashflix on Google Play',
            Icons.thumb_up,
          ),
          const SizedBox(height: 8),
          _buildSocialRewardItem(
            '2 Bonus',
            'Thumbs up to Dashflix on App Store',
            Icons.thumb_up,
          ),
        ],
      ),
    );
  }

  Widget _buildSocialRewardItem(String bonus, String description, IconData icon) {
    return Container(
      height: 72,
      decoration: BoxDecoration(
        color: const Color(0xFF2C2631),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                gradient: const LinearGradient(
                  colors: [Color(0xFFFF2EA4), Color(0xFF852EFF)],
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.yellow.withValues(alpha: 0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Image.asset(
                'assets/images/rewards/star_reward_icon.png',
                width: 20,
                height: 20,
                fit: BoxFit.contain,
              ),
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
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: const Color(0xFF852EFF),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Transform.rotate(
                angle: 3.14159,
                child: Image.asset(
                  'assets/images/rewards/arrow_next.png',
                  width: 24,
                  height: 24,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDailyTasks() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Daily Watching Rewards',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 16),
          Column(
            children: [
              _buildTaskItem('20 Points', 'Watch 5 episodes (0/5)', true),
              const SizedBox(height: 8),
              _buildTaskItem('20 Points', 'Watch 5 episodes (0/5)', false),
              const SizedBox(height: 8),
              _buildTaskItem('20 Points', 'Watch 10 episodes (0/10)', false),
              const SizedBox(height: 8),
              _buildTaskItem('20 Points', 'Watch 10 episodes (0/10)', false),
              const SizedBox(height: 8),
              _buildTaskItem('20 Points', 'Watch 10 episodes (0/10)', false),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTaskItem(String points, String description, bool isCompleted) {
    return Container(
      height: 72,
      decoration: BoxDecoration(
        color: const Color(0xFF2C2631),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                gradient: const LinearGradient(
                  colors: [Color(0xFF9911E0), Color(0xFF4464C4), Color(0xFF0BE1AF)],
                ),
              ),
              child: Image.asset(
                'assets/images/rewards/dashflix_token.png',
                width: 16,
                height: 16,
                fit: BoxFit.contain,
              ),
            ),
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
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: const Color(0xFF852EFF),
                borderRadius: BorderRadius.circular(8),
              ),
              child: isCompleted
                  ? const Icon(
                      Icons.check,
                      color: Colors.white,
                      size: 24,
                    )
                  : Image.asset(
                      'assets/images/rewards/arrow_next.png',
                      width: 24,
                      height: 24,
                      fit: BoxFit.contain,
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSpecialCheckIn() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 18),
      height: 277,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF9911E0), Color(0xFF4464C4), Color(0xFF0BE1AF)],
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const Text(
              'Your daily tasks and rewards progress',
              style: TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.76,
              ),
            ),
            const SizedBox(height: 32),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildProgressToken(20, true),
                _buildProgressToken(40, true),
                _buildProgressToken(60, false),
                _buildProgressToken(80, false),
                _buildProgressToken(100, false),
              ],
            ),
            const SizedBox(height: 32),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildBonusReward('+1', false),
                _buildBonusReward('+2', false),
                _buildBonusReward('+3', false),
                _buildBonusReward('+5', true),
              ],
            ),
            const SizedBox(height: 24),
            Container(
              width: double.infinity,
              height: 56,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Color(0xFF9911E0), Color(0xFF4464C4), Color(0xFF0BE1AF)],
                      ),
                    ),
                    child: Image.asset(
                      'assets/images/rewards/premium_bonus_star.png',
                      width: 24,
                      height: 24,
                      fit: BoxFit.contain,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Text(
                    '+5 Extra Bonus!',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w400,
                      foreground: Paint()
                        ..shader = const LinearGradient(
                          colors: [Color(0xFF9911E0), Color(0xFF4464C4), Color(0xFF0BE1AF)],
                        ).createShader(Rect.fromLTWH(0.0, 0.0, 200.0, 70.0)),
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

  Widget _buildProgressToken(int value, bool isActive) {
    return Column(
      children: [
        Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.white),
            borderRadius: BorderRadius.circular(12),
            color: isActive ? Colors.white : Colors.transparent,
          ),
          child: Image.asset(
            'assets/images/rewards/dashflix_token.png',
            width: 12,
            height: 12,
            fit: BoxFit.contain,
            color: isActive ? const Color(0xFF9911E0) : Colors.white,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          value.toString(),
          style: TextStyle(
            color: isActive ? Colors.white : Colors.white.withValues(alpha: 0.5),
            fontSize: 10,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildBonusReward(String bonus, bool isActive) {
    return Container(
      width: 50,
      height: 58,
      decoration: BoxDecoration(
        color: isActive ? const Color(0xFF6B28FC) : Colors.transparent,
        border: Border.all(
          color: const Color(0xFF0BE1AF),
          width: 1,
        ),
        borderRadius: BorderRadius.circular(4),
        boxShadow: isActive
            ? [
                BoxShadow(
                  color: const Color(0xFF0BE1AF).withValues(alpha: 0.3),
                  blurRadius: 9,
                ),
              ]
            : null,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: const LinearGradient(
                colors: [Color(0xFFFF2EA4), Color(0xFF852EFF)],
              ),
            ),
            child: Image.asset(
              'assets/images/rewards/mid_tier_reward.png',
              width: 16,
              height: 16,
              fit: BoxFit.contain,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            bonus,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w700,
              fontStyle: FontStyle.italic,
            ),
          ),
        ],
      ),
    );
  }
}
