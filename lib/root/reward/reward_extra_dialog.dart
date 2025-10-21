import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:dashflix/utils/widgets/purple_gradient_button.dart';
import 'package:flutter/material.dart';

/// 每日簽到對話框
class RewardExtraDialog extends StatelessWidget {
  final int bonusAmount; // 獲得的 bonus 數量
  final VoidCallback? onConfirm; // 點擊確認按鈕

  const RewardExtraDialog({super.key, this.bonusAmount = 1, this.onConfirm});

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
            28.heightSpace(),
            Text("Congratulations!", style: inter900_24),
            32.heightSpace(),
            Text("You got an extra $bonusAmount bonus!", style: inter500_12),
            16.heightSpace(),
            // 中間 Bonus 圖標
            Image.asset('assets/images/rewards/icon_star_120.png'),
            16.heightSpace(),
            // +X Bonus 文字
            Text("+$bonusAmount Bonus", style: inter700_32),
            25.heightSpace(),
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
    VoidCallback? onConfirm,
  }) {
    return showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => RewardExtraDialog(
        bonusAmount: bonusAmount,
        onConfirm: onConfirm ?? () => Navigator.of(context).pop(),
      ),
    );
  }
}
