import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:dashflix/utils/widgets/purple_gradient_button.dart';
import 'package:flutter/material.dart';

/// 每日簽到對話框
class RewardDailyBonusDialog extends StatelessWidget {
  final int bonusAmount; // 獲得的 bonus 數量
  final VoidCallback? onWatchAds; // 點擊看廣告按鈕
  final VoidCallback? onConfirm; // 點擊確認按鈕

  const RewardDailyBonusDialog({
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
        // height: double.infinity,
        decoration: BoxDecoration(
          image: const DecorationImage(
            //背景圖
            image: AssetImage(
              'assets/images/rewards/bg_dialog_daily_check.png',
            ),
            fit: BoxFit.fill,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            30.heightSpace(),
            Text("Daily Check-In", style: inter900_24),
            38.heightSpace(),
            // 中間 Bonus 圖標
            Image.asset('assets/images/rewards/icon_star_120.png'),
            8.heightSpace(),
            // +X Bonus 文字
            Text("+$bonusAmount Bonus", style: inter700_32),
            17.heightSpace(),
            // 觀看按鈕
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(vertical: 16),
                backgroundColor: Colors.transparent,
                shadowColor: Colors.transparent,
              ),
              onPressed: onWatchAds,
              child: Container(
                width: 256,
                height: 40,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/images/rewards/btn_ads_bg.png'),
                    fit: BoxFit.fill,
                  ),
                ),
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 35),
                    child: Text('Watch Ads And Get Double', style: inter500_12),
                  ),
                ),
              ),
            ),
            // 確認按鈕
            PurpleGradientButton(
              width: 256,
              height: 40,
              text: 'Confirm',
              textStyle: inter500_14,
              onTap: onConfirm,
            ),

            24.heightSpace(),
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
      builder: (context) => RewardDailyBonusDialog(
        bonusAmount: bonusAmount,
        onWatchAds: onWatchAds ?? () => Navigator.of(context).pop(),
        onConfirm: onConfirm ?? () => Navigator.of(context).pop(),
      ),
    );
  }
}
