import 'package:flutter/material.dart';

/// 每日簽到對話框
class RewardDailyCheckDialog extends StatelessWidget {
  final int bonusAmount; // 獲得的 bonus 數量
  final VoidCallback? onWatchAds; // 點擊看廣告按鈕
  final VoidCallback? onConfirm; // 點擊確認按鈕

  const RewardDailyCheckDialog({
    super.key,
    this.bonusAmount = 1,
    this.onWatchAds,
    this.onConfirm,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        width: 288,
        height: 398,
        decoration: BoxDecoration(
          color: const Color(0xFF1C1D21),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Stack(
          children: [
            // 背景裝飾 - 左上角
            Positioned(
              left: -67,
              top: -39,
              child: Opacity(
                opacity: 0.1,
                child: Image.asset(
                  'assets/images/rewards/icon_bonus_120.png',
                  width: 180,
                  height: 180,
                  fit: BoxFit.contain,
                ),
              ),
            ),

            // 背景裝飾 - 右中
            Positioned(
              right: -59,
              top: 96,
              child: Opacity(
                opacity: 0.1,
                child: Image.asset(
                  'assets/images/rewards/icon_bonus_120.png',
                  width: 180,
                  height: 180,
                  fit: BoxFit.contain,
                ),
              ),
            ),

            // 背景裝飾 - 左下角
            Positioned(
              left: -67,
              bottom: -20,
              child: Opacity(
                opacity: 0.1,
                child: Image.asset(
                  'assets/images/rewards/icon_bonus_120.png',
                  width: 180,
                  height: 180,
                  fit: BoxFit.contain,
                ),
              ),
            ),

            // 內容層
            Column(
              children: [
                // 標題區域
                Container(
                  height: 56,
                  alignment: Alignment.center,
                  child: const Text(
                    'Daily Check-In',
                    style: TextStyle(
                      fontFamily: 'Roboto',
                      fontWeight: FontWeight.w900,
                      fontSize: 24,
                      height: 28 / 24,
                      letterSpacing: 1.2,
                      color: Colors.white,
                    ),
                  ),
                ),

                // 中間 Bonus 顯示區域
                Expanded(
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      // Bonus 圖標
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Bonus 圖標
                          Container(
                            width: 120,
                            height: 120,
                            decoration: BoxDecoration(
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(0xFFFCC721).withValues(alpha: 0.664),
                                  offset: const Offset(0, -2),
                                  blurRadius: 9,
                                ),
                                BoxShadow(
                                  color: const Color(0xFFB943E9),
                                  offset: const Offset(0, 1),
                                  blurRadius: 7,
                                ),
                              ],
                            ),
                            child: Image.asset(
                              'assets/images/rewards/icon_bonus_120.png',
                              fit: BoxFit.contain,
                            ),
                          ),

                          const SizedBox(height: 16),

                          // Bonus 數量文字
                          Text(
                            '+$bonusAmount Bonus',
                            style: const TextStyle(
                              fontFamily: 'Roboto',
                              fontWeight: FontWeight.w700,
                              fontSize: 32,
                              height: 38 / 32,
                              letterSpacing: 1.73333,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                // 按鈕區域
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    children: [
                      // Watch Ads 按鈕
                      GestureDetector(
                        onTap: onWatchAds,
                        child: Container(
                          width: double.infinity,
                          height: 40,
                          decoration: BoxDecoration(
                            image: const DecorationImage(
                              image: AssetImage('assets/images/rewards/btn_ads_bg.png'),
                              fit: BoxFit.cover,
                            ),
                            borderRadius: BorderRadius.circular(80),
                          ),
                          child: const Center(
                            child: Text(
                              'Watch Ads And Get Double',
                              style: TextStyle(
                                fontFamily: 'Roboto',
                                fontWeight: FontWeight.w500,
                                fontSize: 12,
                                height: 14 / 12,
                                letterSpacing: 0.6,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Update Now (確認) 按鈕
                      GestureDetector(
                        onTap: onConfirm,
                        child: Container(
                          width: double.infinity,
                          height: 40,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                              colors: [
                                Color(0xFF5718CC),
                                Color(0xFF9459FF),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(80),
                          ),
                          alignment: Alignment.center,
                          child: const Text(
                            'Update Now',
                            style: TextStyle(
                              fontFamily: 'Roboto',
                              fontWeight: FontWeight.w500,
                              fontSize: 14,
                              height: 16 / 14,
                              letterSpacing: 0.7,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// 顯示對話框的靜態方法
  static Future<void> show(
    BuildContext context, {
    int bonusAmount = 1,
    VoidCallback? onWatchAds,
    VoidCallback? onConfirm,
  }) {
    return showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => RewardDailyCheckDialog(
        bonusAmount: bonusAmount,
        onWatchAds: onWatchAds ?? () => Navigator.of(context).pop(),
        onConfirm: onConfirm ?? () => Navigator.of(context).pop(),
      ),
    );
  }
}
