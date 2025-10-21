import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:dashflix/utils/widgets/purple_gradient_button.dart';
import 'package:flutter/material.dart';

/// 每日簽到對話框
class RewardWatchBonusDialog extends StatelessWidget {
  final int bonusAmount; // 獲得的 bonus 數量
  final int taskIndex; // 第幾個任務
  final int second; // 需要等幾秒才能確定
  final int episodes; // 需要等幾秒才能確定
  final VoidCallback? onConfirm; // 點擊確認按鈕

  const RewardWatchBonusDialog({
    super.key,
    this.bonusAmount = 1,
    this.taskIndex = 1,
    this.second = 10,
    this.episodes = 5,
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
            28.heightSpace(),
            Text("Congratulations!", style: inter900_24),
            32.heightSpace(),
            Text("You have completed your daily task!", style: inter500_12),
            16.heightSpace(),
            // 中間 Bonus 圖標
            Image.asset('assets/images/rewards/icon_star_120.png'),
            16.heightSpace(),
            // +X Bonus 文字
            Text("+$bonusAmount Bonus", style: inter700_32),
            8.heightSpace(),
            Text(
              "Watch $episodes episodes ($episodes/$episodes)",
              style: inter700_32,
            ),
            24.heightSpace(),
            Center(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  _buildProgressCircle(20, taskIndex >= 1),
                  _buildProgressLine(isActive: taskIndex >= 1),
                  _buildProgressCircle(40, taskIndex >= 2),
                  _buildProgressLine(isActive: taskIndex >= 2),
                  _buildProgressCircle(60, taskIndex >= 3),
                  _buildProgressLine(isActive: taskIndex >= 3),
                  _buildProgressCircle(80, taskIndex >= 4),
                  _buildProgressLine(isActive: taskIndex >= 4),
                  _buildProgressCircle(100, taskIndex >= 5),
                ],
              ),
            ),
            48.heightSpace(),
            // 確認按鈕
            PurpleGradientButton(
              width: 256,
              height: 40,
              text: 'Confirm ($second s)',
              textStyle: inter500_14,
              onTap: onConfirm,
            ),
            24.heightSpace(),
          ],
        ),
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

  /// 顯示對話框的靜態方法
  static Future<void> show(
    BuildContext context, {
    bonusAmount = 1,
    taskIndex = 1,
    second = 10,
    episodes = 5,
    VoidCallback? onConfirm,
  }) {
    return showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => RewardWatchBonusDialog(
        bonusAmount: bonusAmount,
        taskIndex: taskIndex,
        second: second,
        episodes: episodes,
        onConfirm: onConfirm ?? () => Navigator.of(context).pop(),
      ),
    );
  }
}
