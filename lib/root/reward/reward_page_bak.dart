import 'package:dashflix/models/reward/task_block_model.dart';
import 'package:dashflix/models/reward/task_detail_model.dart';
import 'package:dashflix/models/reward/task_info_model.dart';
import 'package:dashflix/models/reward/task_sign_in_info_model.dart';
import 'package:dashflix/models/reward/task_sign_in_model.dart';
import 'package:dashflix/models/reward/task_sign_in_daily_model.dart';
import 'package:dashflix/root/reward/reward_extra_dialog.dart';
import 'package:dashflix/root/reward/reward_one_day_pass_dialog.dart';
import 'package:dashflix/root/reward/reward_provider.dart';
import 'package:dashflix/root/root_provider.dart';
import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:dashflix/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'reward_daily_bonus_dialog.dart';
import 'reward_watch_bonus_dialog.dart';

/// TODO Daily watching 交互
/// TODO New User Benefits 交互

/// 獎勵頁面主頁面
/// 包含用戶獎勵資訊、簽到系統、每日任務等功能
class RewardPageBak extends StatelessWidget {
  const RewardPageBak({super.key});

  @override
  Widget build(BuildContext context) {
    var readProvider = context.read<RewardProvider>();

    return Scaffold(
      backgroundColor: const Color(0xFF1C1D21),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.zero,
          // children: initTaskBlocksView(readProvider, context),
        ),
      ),
    );
  }

  /// 構建任務區塊視圖
  /// 參考 RewardViewModel 的處理邏輯，數據已在 provider 中分類處理
  /// 按照固定順序渲染組件，而不是通過字符串匹配
  // List<Widget> initTaskBlocksView(
  //   RewardProvider readProvider,
  //   BuildContext context,
  // ) {
  //   List<Widget> widgets = [];

  //   // 1. 用戶金幣顯示
  //   widgets.add(_buildUserBonusDisplay(context));
  //   widgets.add(24.heightSpace());

  //   // 2. 簽到任務卡片
  //   // 查找簽到任務數據（用於傳遞給子組件）
  //   final signTask = readProvider.items.firstWhere(
  //     (item) => item.activity_name == '签到任务',
  //     orElse: () => TaskInfoModel(),
  //   );
  //   if (signTask.activity_id.isNotEmpty && readProvider.signItems.isNotEmpty) {
  //     widgets.add(_buildDailyCheckInCard(readProvider, context, signTask));
  //     widgets.add(24.heightSpace());
  //   }

  //   // 3. 新手福利任務
  //   // 查找新手任務數據
  //   final newUserTask = readProvider.items.firstWhere(
  //     (item) => item.activity_name == '新手任务',
  //     orElse: () => TaskInfoModel(),
  //   );
  //   if (newUserTask.activity_id.isNotEmpty &&
  //       newUserTask.activity_info.isNotEmpty) {
  //     widgets.add(initNewUserBenefitsView(readProvider, newUserTask));
  //     widgets.add(24.heightSpace());
  //   }

  //   // 4. 每日觀看廣告任務
  //   // 查找日常任務數據
  //   final dailyTask = readProvider.items.firstWhere(
  //     (item) => item.activity_name == '日常任务',
  //     orElse: () => TaskInfoModel(),
  //   );
  //   if (dailyTask.activity_id.isNotEmpty &&
  //       dailyTask.activity_info.isNotEmpty) {
  //     widgets.add(
  //       initDailyAdvertisementTasksView(readProvider, context, dailyTask),
  //     );
  //     widgets.add(24.heightSpace());
  //   }

  //   return widgets;
  // }

  // /// 構建獎勵積分顯示區域
  // /// 顯示用戶當前擁有的獎勵積分數量和到期時間
  // Widget _buildUserBonusDisplay(BuildContext context) {
  //   final readProvider = context.read<RewardProvider>();
  //   final provider = context.watch<RewardProvider>();
  //   return SizedBox(
  //     width: 375,
  //     child: Column(
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: [
  //         Padding(
  //           padding: EdgeInsets.symmetric(horizontal: 16),
  //           child: Column(
  //             crossAxisAlignment: CrossAxisAlignment.start,
  //             children: [
  //               Text('Your Bonus:', style: inter400_12),
  //               Row(
  //                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //                 children: [
  //                   Image.asset('assets/images/rewards/star_reward_icon.png'),
  //                   Text(provider.bonusText, style: inter700_36),
  //                 ],
  //               ),
  //               RichText(
  //                 text: TextSpan(
  //                   style: inter300_10,
  //                   children: [
  //                     TextSpan(
  //                       text:
  //                           'We will prioritize using bonuses to unlock episodes. You have ',
  //                     ),
  //                     TextSpan(
  //                       text: provider.bonusText,
  //                       style: TextStyle(
  //                         color: Color(0xFF0BE1AF),
  //                         fontWeight: FontWeight.w600,
  //                       ),
  //                     ),
  //                     TextSpan(text: ' bonuses, which will expire in '),
  //                     TextSpan(
  //                       text: '2 days',
  //                       style: TextStyle(
  //                         color: Color(0xFF0BE1AF),
  //                         fontWeight: FontWeight.w600,
  //                       ),
  //                     ),
  //                     TextSpan(text: '.'),
  //                   ],
  //                 ),
  //               ),
  //             ],
  //           ),
  //         ),
  //       ],
  //     ),
  //   );
  // }

  // /// 構建簽到區域
  // /// 包含連續簽到天數、每日簽到獎勵和第7天特殊獎勵
  // /// TODO Day 7 連動
  // Widget _buildDailyCheckInCard(
  //   RewardProvider readProvider,
  //   BuildContext context,
  //   TaskInfoModel item,
  // ) {
  //   final provider = context.watch<RewardProvider>();

  //   return Container(
  //     margin: const EdgeInsets.symmetric(horizontal: 18),
  //     padding: const EdgeInsets.all(20),
  //     decoration: BoxDecoration(
  //       color: const Color(0xFF2A2A2E),
  //       borderRadius: BorderRadius.circular(12),
  //     ),
  //     child: Column(
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: [
  //         Text(
  //           provider.getFormattedSignDaysTitle(
  //             int.tryParse(provider.signDaysTitle) ?? 1,
  //           ),
  //           style: inter600_12,
  //         ),
  //         20.heightSpace(),
  //         Row(
  //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //           children: List.generate(6, (index) {
  //             return _buildSingleCheckInDay(
  //               readProvider,
  //               context,
  //               index,
  //               item,
  //               item.sign_in_task.sign_calendar[index],
  //             );
  //           }),
  //         ),
  //         16.heightSpace(),
  //         _buildDay7OneDayPass(provider, context),
  //       ],
  //     ),
  //   );
  // }

  // /// 構建第七天 One Day Pass 按鈕
  // /// 根據第七天的簽到狀態控制是否可點擊和顯示遮罩
  // Widget _buildDay7OneDayPass(RewardProvider provider, BuildContext context) {
  //   // 從 signItems 的第七筆資料（index 6）判斷第七天的狀態
  //   final signItems = provider.signItems;
  //   final day7Data = signItems.length > 6 ? signItems[6].signCalendar : null;

  //   // 判斷是否為第七天（今天）
  //   final signDays = int.tryParse(provider.signDaysTitle) ?? 0;
  //   final isDay7Today = signDays == 6; // 已經簽到 6 天，今天是第 7 天

  //   // 第七天的簽到判斷：signDays 為 6 並且 day7Data 已簽到
  //   final isDay7Signed =
  //       isDay7Today && (day7Data != null && day7Data.signStatus != 0);

  //   final canClickDay7 = !isDay7Signed && isDay7Today;

  //   // 如果是第七天（今天），使用 enable 背景；否則使用普通背景
  //   final backgroundImage = isDay7Today
  //       ? 'assets/images/rewards/day_7_bg_enable.png'
  //       : 'assets/images/rewards/day_7_bg.png';

  //   return GestureDetector(
  //     onTap: canClickDay7
  //         ? () {
  //             RewardOneDayPassDialog.show(context);
  //           }
  //         : null,
  //     child: Container(
  //       width: double.infinity,
  //       height: 80,
  //       decoration: BoxDecoration(
  //         image: DecorationImage(
  //           image: AssetImage(backgroundImage),
  //           fit: BoxFit.fill,
  //         ),
  //       ),
  //       child: Stack(
  //         children: [
  //           Center(
  //             child: Column(
  //               mainAxisAlignment: MainAxisAlignment.center,
  //               children: [
  //                 Text('Day 7', style: inter600_12),
  //                 4.heightSpace(),
  //                 Text("1 Day Pass", style: inter600_18),
  //                 4.heightSpace(),
  //                 Text('Unlock all series!', style: inter400_10),
  //               ],
  //             ),
  //           ),
  //           // 如果已簽到，顯示遮罩
  //           if (isDay7Signed)
  //             Positioned.fill(
  //               child: Container(
  //                 decoration: BoxDecoration(
  //                   image: DecorationImage(
  //                     image: AssetImage(
  //                       'assets/images/rewards/day_7_bg_mask.png',
  //                     ),
  //                     fit: BoxFit.fill,
  //                   ),
  //                 ),
  //               ),
  //             ),
  //         ],
  //       ),
  //     ),
  //   );
  // }

  // /// 構建單個簽到日期項目
  // /// [context] BuildContext 用於顯示對話框
  // /// [day] 簽到天數 (1-6)
  // /// [award] 獎勵金幣數量
  // /// [isSigned] 是否已簽到（控制是否顯示打勾遮罩）
  // /// [isClickable] 是否可點擊（控制是否顯示綠色外框）
  // Widget _buildSingleCheckInDay(
  //   RewardProvider readProvider,
  //   BuildContext context,
  //   int index,
  //   TaskInfoModel info,
  //   TaskSignInDailyModel item,
  // ) {
  //   bool isSigned = item.sign_status == 1; // 是否已簽到

  //   var sign_info = info.sign_in_task.sign_info;
  //   if (sign_info.sign_days > index) {
  //     isSigned = true;
  //   }

  //   return GestureDetector(
  //     onTap: !isSigned
  //         ? () {
  //             showDialog(
  //               context: context,
  //               builder: (context) => RewardDailyBonusDialog(
  //                 bonusAmount: item.award,
  //                 onWatchAds: () {
  //                   Navigator.of(context).pop();
  //                   readProvider.didPressedWatchAd(info, item);
  //                 },
  //                 onConfirm: () {
  //                   Navigator.of(context).pop();
  //                   readProvider.didPressedSignIn(info, item);
  //                 },
  //               ),
  //             );
  //           }
  //         : null,
  //     child: Column(
  //       children: [
  //         Opacity(
  //           opacity: isSigned ? 1.0 : 0.3,
  //           child: Container(
  //             width: 47,
  //             height: 50,
  //             decoration: BoxDecoration(
  //               color: const Color(0xFF3A3A3E),
  //               border: Border.all(color: const Color(0xFF0BE1AF), width: 1),
  //               borderRadius: BorderRadius.circular(4),
  //             ),
  //             child: Stack(
  //               alignment: Alignment.center,
  //               children: [
  //                 Column(
  //                   mainAxisAlignment: MainAxisAlignment.center,
  //                   crossAxisAlignment: CrossAxisAlignment.center,
  //                   children: [
  //                     Container(
  //                       width: 20,
  //                       height: 20,
  //                       decoration: BoxDecoration(
  //                         borderRadius: BorderRadius.circular(10),
  //                       ),
  //                       child: Image.asset(
  //                         'assets/images/rewards/star_reward_icon.png',
  //                         width: 20,
  //                         height: 20,
  //                         fit: BoxFit.contain,
  //                       ),
  //                     ),
  //                     Text('+${item.award}', style: inter700_12),
  //                   ],
  //                 ),
  //                 // 顯示已簽到的遮罩和打勾
  //                 if (isSigned)
  //                   Positioned.fill(
  //                     child: Container(
  //                       decoration: BoxDecoration(
  //                         color: Colors.black.withValues(alpha: 0.5),
  //                         borderRadius: BorderRadius.circular(4),
  //                       ),
  //                       child: const Center(
  //                         child: Icon(
  //                           Icons.check_circle,
  //                           color: Color(0xFF0BE1AF),
  //                           size: 24,
  //                         ),
  //                       ),
  //                     ),
  //                   ),
  //               ],
  //             ),
  //           ),
  //         ),
  //         4.heightSpace(),
  //         Text('Day ${item.activity_value}', style: inter400_10),
  //       ],
  //     ),
  //   );
  // }

  // /// 構建新用戶福利標題
  // /// 顯示新用戶專屬福利的標題文字
  // Widget initBlockTitle(String title) {
  //   return Padding(
  //     padding: EdgeInsets.symmetric(horizontal: 16),
  //     child: Align(
  //       alignment: Alignment.centerLeft,
  //       child: Text(title, style: inter500_18),
  //     ),
  //   );
  // }

  // // 新手任務
  // Widget initNewUserBenefitsView(
  //   RewardProvider readProvider,
  //   TaskInfoModel item,
  // ) {
  //   return Column(
  //     children: [
  //       initBlockTitle('New User Benefits'),
  //       12.heightSpace(),
  //       _buildSocialMediaTasks(readProvider, item),
  //     ],
  //   );
  // }

  // /// 構建社交媒體獎勵區域
  // /// 包含Facebook、Google登入和TikTok關注等社交任務獎勵
  // Widget _buildSocialMediaTasks(
  //   RewardProvider readProvider,
  //   TaskInfoModel item,
  // ) {
  //   List<Widget> widgets = [];

  //   for (int i = 0; i < item.activity_info.length; i++) {
  //     var info = item.activity_info[i];

  //     if (widgets.isNotEmpty) {
  //       widgets.add(8.heightSpace());
  //     }

  //     widgets.add(
  //       _buildSocialTaskItem(
  //         i,
  //         info,
  //         onTap: () => readProvider.didPressedToDo(item, info),
  //       ),
  //     );
  //   }

  //   return Padding(
  //     padding: const EdgeInsets.symmetric(horizontal: 18),
  //     child: Column(children: widgets),
  //   );
  // }

  // // 每日觀看廣告任務
  // Widget initDailyAdvertisementTasksView(
  //   RewardProvider readProvider,
  //   BuildContext context,
  //   TaskInfoModel item,
  // ) {
  //   return Column(
  //     children: [
  //       initBlockTitle('Daily Watching Rewards'),
  //       12.heightSpace(),
  //       _buildProgressRewardsCard(),
  //       16.heightSpace(),
  //       _buildWatchingTasksList(readProvider, context, item),
  //       24.heightSpace(),
  //     ],
  //   );
  // }

  // /// 構建單個社交媒體獎勵項目
  // Widget _buildSocialTaskItem(
  //   int index,
  //   TaskDetailModel item, {
  //   // TaskSignInDailyModel? daily, // 每日簽到
  //   // 每日任務
  //   // TaskSignInModel? signin, // 每日簽到配置
  //   Function()? onTap,
  //   bool isBonus = true,
  // }) {
  //   bool isFinished = item.status == 1; // 是否已完成

  //   return Opacity(
  //     opacity: isFinished ? 0.5 : 1.0,
  //     child: Container(
  //       decoration: BoxDecoration(
  //         color: const Color(0xFF2C2631),
  //         borderRadius: BorderRadius.circular(14),
  //       ),
  //       child: Stack(
  //         children: [
  //           Container(
  //             padding: const EdgeInsets.all(16),
  //             child: Row(
  //               children: [
  //                 Expanded(
  //                   child: Column(
  //                     crossAxisAlignment: CrossAxisAlignment.start,
  //                     children: [
  //                       Container(
  //                         padding: EdgeInsets.only(left: 30),
  //                         child: Text(
  //                           '${item.award} ${isBonus ? 'Bonus' : 'Points'}',
  //                           style: inter500_18,
  //                         ),
  //                       ),
  //                       8.heightSpace(),
  //                       Text(
  //                         isBonus
  //                             ? item.activity_value_title
  //                             : 'Watch ${item.activity_value} episodes (${item.count}/${item.activity_value})',
  //                         style: inter400_12,
  //                       ),
  //                     ],
  //                   ),
  //                 ),
  //                 GestureDetector(
  //                   onTap: isFinished ? null : onTap,
  //                   child: Container(
  //                     width: 40,
  //                     height: 40,
  //                     decoration: BoxDecoration(
  //                       color: Color(0xFF852EFF),
  //                       borderRadius: BorderRadius.circular(8),
  //                     ),
  //                     child: Icon(
  //                       isFinished
  //                           ? Icons.check_circle_outline_rounded
  //                           : Icons.arrow_forward,
  //                       color: Colors.white,
  //                     ),
  //                   ),
  //                 ),
  //               ],
  //             ),
  //           ),

  //           //
  //           Positioned(
  //             left: 8,
  //             top: 12,
  //             child: Image.asset(
  //               isBonus
  //                   ? 'assets/images/reward/icon_bonus_36.png'
  //                   : 'assets/images/reward/icon_token_36.png',
  //             ),
  //           ),
  //         ],
  //       ),
  //     ),
  //   );
  // }

  // /// 構建進度條連接線
  // /// 用於連接進度點的橫線，根據狀態顯示不同顏色
  // /// [isActive] true顯示綠色（已完成），false顯示灰色（未完成）
  // Widget _buildProgressLine({required bool isActive}) {
  //   return Padding(
  //     padding: const EdgeInsets.only(top: 12),
  //     child: Container(
  //       height: 4,
  //       width: 35,
  //       decoration: BoxDecoration(
  //         color: isActive ? const Color(0xFF10B981) : Colors.grey,
  //         borderRadius: BorderRadius.circular(2),
  //       ),
  //     ),
  //   );
  // }

  // /// 構建每日觀看獎勵標題
  // /// 獨立的widget，可重複使用的標題組件
  // Widget _buildWatchingRewardsTitle() {
  //   return Padding(
  //     padding: const EdgeInsets.symmetric(horizontal: 18),
  //     child: Align(
  //       alignment: Alignment.centerLeft,
  //       child: const Text(
  //         'Daily Watching Rewards',
  //         style: TextStyle(
  //           color: Colors.white,
  //           fontSize: 18,
  //           fontWeight: FontWeight.w500,
  //         ),
  //       ),
  //     ),
  //   );
  // }

  // /// 構建每日觀看任務列表
  // /// 顯示不同觀看次數的獎勵任務（1次、5次、10次、30次、50次）
  // Widget _buildWatchingTasksList(
  //   RewardProvider readProvider,
  //   BuildContext context,
  //   TaskInfoModel item,
  // ) {
  //   List<Widget> widgets = [];

  //   for (int i = 0; i < item.activity_info.length; i++) {
  //     var info = item.activity_info[i];

  //     if (widgets.isNotEmpty) widgets.add(8.heightSpace());

  //     widgets.add(
  //       _buildSocialTaskItem(
  //         i,
  //         info,
  //         isBonus: false,
  //         onTap: () => readProvider.didPressedToDoWatchAd(context),
  //       ),
  //     );
  //   }

  //   return Padding(
  //     padding: const EdgeInsets.symmetric(horizontal: 18),
  //     child: Column(children: widgets),
  //   );
  // }

  // /// 構建特殊簽到區域
  // /// 包含每日任務進度條、獎勵展示和額外獎勵按鈕
  // Widget _buildProgressRewardsCard() {
  //   return Container(
  //     margin: EdgeInsets.symmetric(horizontal: 16),
  //     decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
  //     clipBehavior: Clip.hardEdge,
  //     child: Stack(
  //       children: [
  //         // 背景圖
  //         Positioned.fill(
  //           child: Image.asset(
  //             'assets/images/reward/background_reward.png',
  //             fit: BoxFit.fill,
  //           ),
  //         ),

  //         //
  //         Container(
  //           padding: EdgeInsets.all(16),
  //           child: Column(
  //             children: [
  //               SizedBox(
  //                 width: double.infinity,
  //                 child: Text(
  //                   'Your daily tasks and extra bonus',
  //                   textAlign: TextAlign.left,
  //                   style: inter700_14,
  //                 ),
  //               ),
  //               24.heightSpace(),
  //               Container(
  //                 padding: EdgeInsets.symmetric(horizontal: 20),
  //                 child: Row(
  //                   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
  //                   children: [
  //                     _buildRewardIcon(1, false),
  //                     _buildRewardIcon(1, false),
  //                     _buildRewardIcon(2, false),
  //                     _buildRewardIcon(3, false),
  //                     _buildRewardIcon(5, true),
  //                   ],
  //                 ),
  //               ),
  //               16.heightSpace(),
  //               Center(
  //                 child: Row(
  //                   crossAxisAlignment: CrossAxisAlignment.start,
  //                   mainAxisSize: MainAxisSize.min,
  //                   children: [
  //                     _buildProgressCircle(20, true),
  //                     _buildProgressLine(isActive: true),
  //                     _buildProgressCircle(40, true),
  //                     _buildProgressLine(isActive: true),
  //                     _buildProgressCircle(60, false),
  //                     _buildProgressLine(isActive: true),
  //                     _buildProgressCircle(80, false),
  //                     _buildProgressLine(isActive: true),
  //                     _buildProgressCircle(100, false),
  //                   ],
  //                 ),
  //               ),
  //               24.heightSpace(),
  //               Image.asset('assets/images/rewards/extra_bonus_button_bg.png'),
  //             ],
  //           ),
  //         ),
  //       ],
  //     ),
  //   );
  // }

  // /// 構建進度條節點
  // /// 顯示進度值的圓形節點，包含代幣圖標和數值
  // /// [value] 進度值（20、40、60、80、100）
  // /// [isActive] 是否為已達成狀態
  // Widget _buildProgressCircle(int value, bool isActive) {
  //   return Column(
  //     children: [
  //       Image.asset('assets/images/rewards/token24.png'),
  //       const SizedBox(height: 8),
  //       Text(
  //         value.toString(),
  //         style: TextStyle(
  //           color: isActive
  //               ? Colors.white
  //               : Colors.white.withValues(alpha: 0.5),
  //           fontSize: 10,
  //           fontWeight: FontWeight.w500,
  //         ),
  //       ),
  //     ],
  //   );
  // }

  // /// 構建獎勵積分展示
  // /// 顯示不同等級的獎勵積分圖標
  // /// [bonus] 獎勵積分數量（1、2、3、5）
  // /// [isActive] 是否為高亮狀態（目前未使用）
  // Widget _buildRewardIcon(int bonus, bool isActive) {
  //   String bonusNumber = bonus.toString();
  //   String imagePath = 'assets/images/rewards/bonus$bonusNumber.png';
  //   return SizedBox(
  //     width: 50,
  //     height: 58,
  //     child: Image.asset(
  //       imagePath,
  //       width: 16,
  //       height: 16,
  //       fit: BoxFit.contain,
  //       errorBuilder: (context, error, stackTrace) {
  //         // Fallback to default image if specific bonus image not found
  //         return Image.asset(
  //           'assets/images/rewards/mid_tier_reward.png',
  //           width: 16,
  //           height: 16,
  //           fit: BoxFit.contain,
  //         );
  //       },
  //     ),
  //   );
  // }
}
