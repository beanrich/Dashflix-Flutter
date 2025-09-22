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
                  _buildBonusSection(),
                  const SizedBox(height: 24),
                  _buildCheckInSection(),
                  const SizedBox(height: 32),
                  _buildNewUserBenefits(),
                  const SizedBox(height: 24),
                  _buildSocialRewards(),
                  const SizedBox(height: 32),
                  _buildSpecialCheckIn(),
                  // _buildDailyProgressRewards(),
                  const SizedBox(height: 24),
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

  Widget _buildSocialRewardItem(String bonus, String description, IconData icon) {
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
            Image.asset(
              'assets/images/rewards/dashflix_token.png',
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
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Your daily tasks and extra bonus',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.76,
                ),
              ),
            ),
            const SizedBox(height: 32),
            // Row(
            //   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            //   children: [
            //     _buildProgressToken(20, true),
            //     _buildProgressToken(40, true),
            //     _buildProgressToken(60, false),
            //     _buildProgressToken(80, false),
            //     _buildProgressToken(100, false),
            //   ],
            // ),
            // const SizedBox(height: 32),
            // Row(
            //   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            //   children: [
            //     _buildBonusReward('+1', false),
            //     _buildBonusReward('+2', false),
            //     _buildBonusReward('+3', false),
            //     _buildBonusReward('+5', true),
            //   ],
            // ),
            const SizedBox(height: 60),
            Center(
              child: Container(
                width: double.infinity,
                height: 56,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  image: const DecorationImage(
                    image: AssetImage('assets/images/reward/extra_bonus_button_bg.png'),
                    fit: BoxFit.cover,
                  ),
                ),
                  ),
            ),
            const SizedBox(height: 16),
            // Center(
            //   child: ElevatedButton.icon(
            //     onPressed: () {
            //       // Handle button tap
            //     },
            //     style: ElevatedButton.styleFrom(
            //       backgroundColor: Colors.white,
            //       foregroundColor: const Color(0xFF9911E0),
            //       minimumSize: const Size(double.infinity, 56),
            //       shape: RoundedRectangleBorder(
            //         borderRadius: BorderRadius.circular(8),
            //       ),
            //       elevation: 2,
            //     ),
            //     icon: Container(
            //       width: 32,
            //       height: 32,
            //       decoration: const BoxDecoration(
            //         gradient: LinearGradient(
            //           colors: [Color(0xFF9911E0), Color(0xFF4464C4), Color(0xFF0BE1AF)],
            //         ),
            //         borderRadius: BorderRadius.all(Radius.circular(4)),
            //       ),
            //       child: Center(
            //         child: Image.asset(
            //           'assets/images/reward/extra_bonus_icon.png',
            //           width: 20,
            //           height: 20,
            //           fit: BoxFit.contain,
            //           errorBuilder: (context, error, stackTrace) {
            //             return const Icon(
            //               Icons.card_giftcard,
            //               color: Colors.white,
            //               size: 20,
            //             );
            //           },
            //         ),
            //       ),
            //     ),
            //     label: Text(
            //       '+5 Extra Bonus!',
            //       style: TextStyle(
            //         fontSize: 18,
            //         fontWeight: FontWeight.w600,
            //         foreground: Paint()
            //           ..shader = const LinearGradient(
            //             colors: [Color(0xFF9911E0), Color(0xFF4464C4), Color(0xFF0BE1AF)],
            //           ).createShader(const Rect.fromLTWH(0.0, 0.0, 200.0, 70.0)),
            //       ),
            //     ),
            //   ),
            // ),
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

  Widget _buildDailyProgressRewards() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 18),
      height: 277,
      child: Stack(
        children: [
          // Main gradient background
          Container(
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment(-0.7, -0.9),
                end: Alignment(0.7, 0.9),
                colors: [
                  Color(0xFF9911E0),
                  Color(0xFF4464C4),
                  Color(0xFF0BE1AF),
                ],
                stops: [0.0144, 0.6389, 1.0],
              ),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.2),
                width: 1,
              ),
            ),
          ),
          // Decorative background effects
          Positioned(
            left: -76,
            top: -102,
            child: Container(
              width: 220,
              height: 179,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(110),
                color: Colors.white.withValues(alpha: 0.1),
              ),
            ),
          ),
          Positioned(
            left: -76,
            top: 170,
            child: Container(
              width: 220,
              height: 179,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(110),
                color: Colors.white.withValues(alpha: 0.1),
              ),
            ),
          ),
          Positioned(
            right: -52,
            top: 32,
            child: Container(
              width: 170,
              height: 220,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(85),
                color: Colors.white.withValues(alpha: 0.1),
              ),
            ),
          ),
          // Content
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                const Text(
                  'Your daily tasks and extra bonus',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.758,
                  ),
                ),
            const SizedBox(height: 32),
            // Progress indicators with connecting lines
            SizedBox(
              width: double.infinity,
              child: Stack(
                children: [
                  // Connecting lines background
                  Positioned(
                    top: 12,
                    left: 49,
                    right: 49,
                    child: SizedBox(
                      height: 2,
                      child: Row(
                        children: [
                          Expanded(
                            child: Container(
                              height: 2,
                              color: Colors.white.withValues(alpha: 0.5),
                            ),
                          ),
                          const SizedBox(width: 20),
                          Expanded(
                            child: Container(
                              height: 2,
                              color: Colors.white.withValues(alpha: 0.5),
                            ),
                          ),
                          const SizedBox(width: 20),
                          Expanded(
                            child: Container(
                              height: 2,
                              color: Colors.white.withValues(alpha: 0.5),
                            ),
                          ),
                          const SizedBox(width: 20),
                          Expanded(
                            child: Container(
                              height: 2,
                              color: Colors.white.withValues(alpha: 0.5),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  // Progress indicators
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(child: _buildProgressIndicator(20, true)),
                      Expanded(child: _buildProgressIndicator(40, true)),
                      Expanded(child: _buildProgressIndicator(60, false)),
                      Expanded(child: _buildProgressIndicator(80, false)),
                      Expanded(child: _buildProgressIndicator(100, false)),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            // Reward boxes
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildRewardBox('+1', false),
                _buildRewardBox('+2', false),
                _buildRewardBox('+3', false),
                _buildRewardBox('+5', true),
              ],
            ),
            const SizedBox(height: 24),
            // Extra bonus button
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
                        colors: [
                          Color(0xFF9911E0),
                          Color(0xFF4464C4),
                          Color(0xFF0BE1AF),
                        ],
                      ),
                      borderRadius: BorderRadius.all(Radius.circular(4)),
                    ),
                    child: Center(
                      child: Image.asset(
                        'assets/images/rewards/premium_bonus_star.png',
                        width: 24,
                        height: 24,
                        fit: BoxFit.contain,
                      ),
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
                          colors: [
                            Color(0xFF9911E0),
                            Color(0xFF4464C4),
                            Color(0xFF0BE1AF),
                          ],
                        ).createShader(const Rect.fromLTWH(0.0, 0.0, 200.0, 70.0)),
                    ),
                  ),
                ],
              ),
            ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProgressIndicator(int value, bool isActive) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.white),
            borderRadius: BorderRadius.circular(12),
            color: isActive ? Colors.white : Colors.transparent,
          ),
          child: isActive
              ? const Icon(
                  Icons.check,
                  color: Color(0xFF9911E0),
                  size: 16,
                )
              : null,
        ),
        const SizedBox(height: 8),
        Text(
          value.toString(),
          style: TextStyle(
            color: isActive ? Colors.white : Colors.white.withValues(alpha: 0.5),
            fontSize: 10,
            fontWeight: FontWeight.w500,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildRewardBox(String reward, bool isHighlighted) {
    return Container(
      width: 50,
      height: 58,
      decoration: BoxDecoration(
        color: isHighlighted ? const Color(0xFF6B28FC) : Colors.transparent,
        border: Border.all(color: const Color(0xFF0BE1AF)),
        borderRadius: BorderRadius.circular(4),
        boxShadow: isHighlighted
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
          SizedBox(
            width: 32,
            height: 32,
            child: Image.asset(
              'assets/images/rewards/mid_tier_reward.png',
              fit: BoxFit.contain,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            reward,
            style: TextStyle(
              color: isHighlighted ? Colors.white : Colors.white.withValues(alpha: 0.5),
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
