import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:dashflix/utils/widgets/purple_gradient_button.dart';
import 'package:flutter/material.dart';

/// 每日簽到對話框
class RewardOneDayPassDialog extends StatelessWidget {
  final VoidCallback? onConfirm; // 點擊確認按鈕

  const RewardOneDayPassDialog({super.key, this.onConfirm});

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
            image: AssetImage('assets/images/rewards/bg_one_day_pass.png'),
            fit: BoxFit.fill,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            30.heightSpace(),
            Text("Daily Check-In", style: inter900_24),
            26.heightSpace(),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 26),
              child: Text(
                "Congratulations! You got your final prize from the daily check-in!",
                style: inter500_12,
              ),
            ),
            24.heightSpace(),
            // 中間 Bonus 圖標
            Image.asset('assets/images/rewards/one_day_pass.png'),
            55.heightSpace(),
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
  static Future<void> show(BuildContext context, {VoidCallback? onConfirm}) {
    return showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => RewardOneDayPassDialog(
        onConfirm: onConfirm ?? () => Navigator.of(context).pop(),
      ),
    );
  }
}
