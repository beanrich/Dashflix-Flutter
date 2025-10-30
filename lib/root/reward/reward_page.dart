import 'package:dashflix/root/reward/reward_one_day_pass_dialog.dart';
import 'package:dashflix/root/reward/reward_provider.dart';
import 'package:dashflix/root/root_provider.dart';
import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'reward_daily_bonus_dialog.dart';

/// TODO _buildProgressRewardsCard UI+Api交互
/// TODO _buildDailyCheckInCard API 交互
/// TODO item背景圖外匡要有漸層
/// TODO 領取完的icon變成時鐘

/// 社交任務類型枚舉
enum SocialTaskType { login, facebook, tiktok }

/// 獎勵頁面主頁面
/// 包含用戶獎勵資訊、簽到系統、每日任務等功能
class RewardPage extends StatelessWidget {
  const RewardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1C1D21),
      body: SingleChildScrollView(
        child: Column(
          children: [
            77.heightSpace(),
            userBonus(context),
            24.heightSpace(),
            _buildDailyCheckInCard(context),
            32.heightSpace(),
            title("New User Benefits"),
            24.heightSpace(),
            socialMediaTasks(context),
            24.heightSpace(),
            title("Daily Watching Rewards"),
            32.heightSpace(),
            _buildProgressRewardsCard(),
            16.heightSpace(),
            watchTasks(),
            120.heightSpace(),
          ],
        ),
      ),
    );
  }

  // 顯示用戶當前金幣數量
  Widget userBonus(BuildContext context) {
    final provider = context.watch<RewardProvider>();
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Your Bonus:', style: inter400_12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Image.asset('assets/images/rewards/star_reward_icon.png'),
              Text(provider.bonusText, style: inter700_36),
            ],
          ),
          RichText(
            text: TextSpan(
              style: inter300_10,
              children: [
                TextSpan(
                  text:
                      'We will prioritize using bonuses to unlock episodes. You have ',
                ),
                TextSpan(
                  text: provider.bonusText,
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
        ],
      ),
    );
  }

  /// 構建簽到區域
  /// 包含連續簽到天數、每日簽到獎勵和第7天特殊獎勵
  /// TODO Day 7 連動
  Widget _buildDailyCheckInCard(BuildContext context) {
    final provider = context.watch<RewardProvider>();
    final signItems = provider.signItems;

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
          Text(
            provider.getFormattedSignDaysTitle(
              int.tryParse(provider.signDaysTitle) ?? 1,
            ),
            style: inter600_12,
          ),
          20.heightSpace(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(6, (index) {
              final item = index < signItems.length ? signItems[index] : null;
              final award = item?.signCalendar.award ?? 1;
              final isSigned = (item?.signCalendar.sign_status ?? 0) != 0;

              // 判斷是否為今天可簽到（顯示綠色外框）
              // 如果沒有資料，預設第一個可以點擊；有資料時根據簽到狀態判斷
              final isClickable = signItems.isEmpty
                  ? index == 0
                  : !provider.signState.isSigned &&
                        provider.signState.isToday &&
                        (index + 1) ==
                            (int.tryParse(provider.signDaysTitle) ?? 0) + 1;

              return _buildSingleCheckInDay(
                context: context,
                day: index + 1,
                award: award,
                isSigned: isSigned,
                isClickable: isClickable,
              );
            }),
          ),
          const SizedBox(height: 16),
          _buildDay7OneDayPass(context, provider),
        ],
      ),
    );
  }

  /// 構建第七天 One Day Pass 按鈕
  /// 根據第七天的簽到狀態控制是否可點擊和顯示遮罩
  Widget _buildDay7OneDayPass(BuildContext context, RewardProvider provider) {
    // 從 signItems 的第七筆資料（index 6）判斷第七天的狀態
    final signItems = provider.signItems;
    final day7Data = signItems.length > 6 ? signItems[6].signCalendar : null;

    // 判斷是否為第七天（今天）
    final signDays = int.tryParse(provider.signDaysTitle) ?? 0;
    final isDay7Today = signDays == 6; // 已經簽到 6 天，今天是第 7 天

    // 第七天的簽到判斷：signDays 為 6 並且 day7Data 已簽到
    final isDay7Signed =
        isDay7Today && (day7Data != null && day7Data.sign_status != 0);

    final canClickDay7 = !isDay7Signed && isDay7Today;

    // 如果是第七天（今天），使用 enable 背景；否則使用普通背景
    final backgroundImage = isDay7Today
        ? 'assets/images/rewards/day_7_bg_enable.png'
        : 'assets/images/rewards/day_7_bg.png';

    return GestureDetector(
      onTap: canClickDay7
          ? () {
              RewardOneDayPassDialog.show(context);
            }
          : null,
      child: Container(
        width: double.infinity,
        height: 80,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(backgroundImage),
            fit: BoxFit.fill,
          ),
        ),
        child: Stack(
          children: [
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Day 7', style: inter600_12),
                  4.heightSpace(),
                  Text("1 Day Pass", style: inter600_18),
                  4.heightSpace(),
                  Text('Unlock all series!', style: inter400_10),
                ],
              ),
            ),
            // 如果已簽到，顯示遮罩
            if (isDay7Signed)
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(
                        'assets/images/rewards/day_7_bg_mask.png',
                      ),
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  /// 構建單個簽到日期項目
  /// [context] BuildContext 用於顯示對話框
  /// [day] 簽到天數 (1-6)
  /// [award] 獎勵金幣數量
  /// [isSigned] 是否已簽到（控制是否顯示打勾遮罩）
  /// [isClickable] 是否可點擊（控制是否顯示綠色外框）
  Widget _buildSingleCheckInDay({
    required BuildContext context,
    required int day,
    required int award,
    required bool isSigned,
    required bool isClickable,
  }) {
    return GestureDetector(
      onTap: isClickable
          ? () {
              showDialog(
                context: context,
                builder: (context) => RewardDailyBonusDialog(
                  bonusAmount: award,
                  onWatchAds: () {
                    // TODO: 實現觀看廣告邏輯
                    Navigator.of(context).pop();
                  },
                  onConfirm: () {
                    // TODO: 實現確認簽到邏輯
                    Navigator.of(context).pop();
                  },
                ),
              );
            }
          : null,
      child: Column(
        children: [
          Container(
            width: 47,
            height: 50,
            decoration: BoxDecoration(
              color: const Color(0xFF3A3A3E),
              border: Border.all(
                color: isClickable
                    ? const Color(0xFF0BE1AF)
                    : const Color(0xFF6A6A6E),
                width: 2.0,
              ),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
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
                      '+$award',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                // 顯示已簽到的遮罩和打勾
                if (isSigned)
                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.5),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: const Center(
                        child: Icon(
                          Icons.check_circle,
                          color: Color(0xFF0BE1AF),
                          size: 24,
                        ),
                      ),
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
      ),
    );
  }

  Widget newUserTitle() {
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
  Widget socialMediaTasks(BuildContext context) {
    final provider = context.watch<RewardProvider>();
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: Column(
        children: [
          _buildSocialTaskItemWithState(
            context: context,
            taskType: SocialTaskType.login,
            bonus: '${provider.loginTaskState.award} Bonus',
            description: 'Login with your FB/Google account.',
            isCompleted: provider.loginTaskState.isCompleted,
            onTap: () => provider.handleLoginTaskClick(context),
          ),
          const SizedBox(height: 8),
          _buildSocialTaskItemWithState(
            context: context,
            taskType: SocialTaskType.facebook,
            bonus: '${provider.facebookTaskState.award} Bonus',
            description: 'Thumbs up to Dashflix on Facebook.',
            isCompleted: provider.facebookTaskState.isCompleted,
            onTap: () => provider.handleFacebookTaskClick(context),
          ),
          const SizedBox(height: 8),
          _buildSocialTaskItemWithState(
            context: context,
            taskType: SocialTaskType.tiktok,
            bonus: '${provider.tiktokTaskState.award} Bonus',
            description: 'Follow Dashflix on Tiktok.',
            isCompleted: provider.tiktokTaskState.isCompleted,
            onTap: () => provider.handleTiktokTaskClick(context),
          ),
        ],
      ),
    );
  }

  /// 構建帶狀態的社交任務項目
  /// [context] BuildContext
  /// [taskType] 任務類型
  /// [bonus] 獎勵積分文字
  /// [description] 任務描述
  /// [isCompleted] 是否已完成
  /// [onTap] 點擊回調
  Widget _buildSocialTaskItemWithState({
    required BuildContext context,
    required SocialTaskType taskType,
    required String bonus,
    required String description,
    required bool isCompleted,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: isCompleted ? null : onTap,
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF2A2A2E),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.all(6),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Image.asset(
                              'assets/images/rewards/star_reward_icon.png',
                            ),
                            Text(bonus, style: inter500_18),
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 6),
                          child: Text(description, style: inter400_12),
                        ),
                        10.heightSpace(),
                      ],
                    ),
                  ),
                  Image.asset('assets/images/rewards/arrow_next.png'),
                  10.widthSpace(),
                ],
              ),
            ),
            // 如果已完成，顯示遮罩
            if (isCompleted)
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: Colors.black.withValues(alpha: 0.2),
                  ),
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
  Widget title(String title) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 18),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(title, style: inter500_18),
      ),
    );
  }

  /// 構建每日觀看任務列表
  /// 顯示不同觀看次數的獎勵任務，從 Provider 動態獲取數據
  Widget watchTasks() {
    return Consumer<RewardProvider>(
      builder: (context, provider, child) {
        final watchEpItems = provider.watchEpItems;

        if (watchEpItems.isEmpty) {
          return const SizedBox.shrink();
        }

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18),
          child: Column(
            children: watchEpItems.asMap().entries.map((entry) {
              final index = entry.key;
              final item = entry.value.activityValue;
              final isCompleted = 2 == 2;

              return Padding(
                padding: EdgeInsets.only(
                  bottom: index < watchEpItems.length - 1 ? 8 : 0,
                ),
                child: GestureDetector(
                  onTap: isCompleted
                      ? null
                      : () {
                          // 導航到首頁觀看影片
                          context.read<RootProvider>().changePage(0);
                        },
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFF2A2A2E),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Stack(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(6),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Image.asset(
                                          'assets/images/rewards/token36.png',
                                        ),
                                        Text(
                                          '${item.award} Bonus',
                                          style: inter500_18,
                                        ),
                                      ],
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(left: 6),
                                      child: Text(
                                        'Watch ${item.activityValue} episodes (${item.count}/${item.activityValue})',
                                        style: inter400_12,
                                      ),
                                    ),
                                    10.heightSpace(),
                                  ],
                                ),
                              ),
                              Image.asset(
                                'assets/images/rewards/arrow_next.png',
                              ),
                              10.widthSpace(),
                            ],
                          ),
                        ),
                        // 如果已完成，顯示遮罩
                        if (isCompleted)
                          Positioned.fill(
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                color: Colors.black.withValues(alpha: 0.2),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        );
      },
    );
  }

  /// 構建特殊簽到區域
  /// 包含每日任務進度條、獎勵展示和額外獎勵按鈕
  /// 根據 Android RewardViewModel 的邏輯動態渲染
  Widget _buildProgressRewardsCard() {
    return Consumer<RewardProvider>(
      builder: (context, provider, child) {
        final extraBonusStates = provider.extraBonusStates;
        final watchEpItems = provider.watchEpItems;

        // 如果沒有數據，不顯示
        if (extraBonusStates.isEmpty || watchEpItems.isEmpty) {
          return const SizedBox.shrink();
        }

        // 獲取前 5 個獎勵狀態（用於顯示獎勵圖標）
        final rewardStates = extraBonusStates.length >= 5
            ? extraBonusStates.sublist(0, 5)
            : extraBonusStates;

        // 獲取第 6 個獎勵狀態（額外獎勵）
        final extraBonusState = extraBonusStates.length > 5
            ? extraBonusStates[5]
            : null;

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
                  style: inter700_14,
                ),
              ),
              const SizedBox(height: 32),
              // 顯示獎勵圖標 - 根據 extraBonusStates 的 isCompleted 判斷
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: rewardStates.map((state) {
                  // 根據 Android 邏輯: isCompleted = (status == 2)
                  return _buildRewardIcon(state.award, false);
                }).toList(),
              ),
              const SizedBox(height: 24),
              // 顯示進度條 - 根據 watchEpItems 的 status 判斷
              Center(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: _buildProgressIndicators(watchEpItems),
                ),
              ),
              const SizedBox(height: 16),
              // 額外獎勵按鈕
              GestureDetector(
                onTap: extraBonusState != null && extraBonusState.canClaim
                    ? () => provider.handleExtraBonusClick(extraBonusState)
                    : null,
                child: Image.asset(
                  extraBonusState != null && extraBonusState.canClaim
                      ? 'assets/images/rewards/extra_bonus_button_bg_click.png'
                      : 'assets/images/rewards/extra_bonus_button_bg.png',
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        );
      },
    );
  }

  /// 構建進度指示器列表
  /// 根據觀看任務的完成狀態動態生成進度圓圈和連接線
  /// Android 邏輯: isCompleted = (status == 2)
  List<Widget> _buildProgressIndicators(List<ActivityValueBean> watchEpItems) {
    List<Widget> indicators = [];

    for (int i = 0; i < watchEpItems.length && i < 5; i++) {
      final item = watchEpItems[i].activityValue;
      // 根據 Android 邏輯: status == 2 才算完成
      final isCompleted = item.status == 2;

      // 添加進度圓圈 (award 值, 是否完成)
      indicators.add(_buildProgressCircle(item.award, isCompleted));

      // 如果不是最後一個，添加連接線
      if (i < watchEpItems.length - 1 && i < 4) {
        // 連接線的顏色根據當前項目的完成狀態
        indicators.add(_buildProgressLine(isActive: isCompleted));
      }
    }

    return indicators;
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
  /// 根據完成狀態顯示不同的圖標，並在底部顯示獎勵數量
  /// [bonus] 獎勵積分數量（1、2、3、5）
  /// [isCompleted] 是否為已完成狀態
  ///   - true: 已完成，顯示 daily_icon_complete.png
  ///   - false: 未完成，顯示 daliy_icon.png
  Widget _buildRewardIcon(int bonus, bool isCompleted) {
    // 根據 isCompleted 狀態選擇圖片
    // 注意: 未完成圖片的文件名拼寫為 'daliy' (原始文件名)
    String imagePath = isCompleted
        ? 'assets/images/rewards/daily_icon_complete.png'
        : 'assets/images/rewards/daliy_icon.png';

    return SizedBox(
      width: 50,
      height: 58,
      child: Stack(
        children: [
          // 圖標作為背景層
          Image.asset(imagePath, width: 50, height: 58, fit: BoxFit.contain),
          // 文字疊加在圖標上方，從底部向上 7px
          Positioned(
            left: 0,
            right: 0,
            bottom: 7,
            child: Text(
              '+$bonus',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
