import 'dart:ffi';

import 'package:dashflix/apis/api_interface.dart';
import 'package:dashflix/manager/ad_manager.dart';
import 'package:dashflix/models/activity_info_model.dart';
import 'package:dashflix/models/reward/task_detail_model.dart';
import 'package:dashflix/models/reward/task_info_model.dart';
import 'package:dashflix/models/reward/task_sign_in_model.dart';
import 'package:dashflix/models/reward/task_sign_in_daily_model.dart';
import 'package:dashflix/models/user_provider.dart';
import 'package:dashflix/root/profile/sign_in_page.dart';
import 'package:dashflix/root/profile/sign_in_provider.dart';
import 'package:dashflix/root/root_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

/// 獎勵頁面狀態管理 Provider
class RewardProvider extends ChangeNotifier {
  // 用戶的金幣數量
  String _bonusText = '0';
  String get bonusText => _bonusText;
  //金幣到期時間
  String _bonusEndTimeText = '';
  String get bonusEndTimeText => _bonusEndTimeText;

  // 登錄獎勵狀態
  SocialTaskState _loginTaskState = SocialTaskState(
    award: 0,
    status: 0,
    isCompleted: false,
    activityId: 0,
    activityValueId: 0,
    content: '',
  );
  SocialTaskState get loginTaskState => _loginTaskState;

  //FB按讚獎勵狀態
  SocialTaskState _facebookTaskState = SocialTaskState(
    award: 0,
    status: 0,
    isCompleted: false,
    activityId: 0,
    activityValueId: 0,
    content: '',
  );
  SocialTaskState get facebookTaskState => _facebookTaskState;

  //Tiktok按讚獎勵狀態
  SocialTaskState _tiktokTaskState = SocialTaskState(
    award: 0,
    status: 0,
    isCompleted: false,
    activityId: 0,
    activityValueId: 0,
    content: '',
  );
  SocialTaskState get tiktokTaskState => _tiktokTaskState;

  // Constants
  static const int _maxWatchEpItems = 5;
  static const int _vipDayIndex = 6;

  // Loading state
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  // Sign-in data
  List<SignItemBean> _signItems = [];
  List<SignItemBean> get signItems => _signItems;

  String _signDaysTitle = '';
  String get signDaysTitle => _signDaysTitle;

  // Watch episode tasks
  List<ActivityValueBean> _watchEpItems = [];
  List<ActivityValueBean> get watchEpItems => _watchEpItems;

  // Sign state
  SignState _signState = SignState(
    isSigned: false,
    isToday: false,
    canSign: false,
  );
  SignState get signState => _signState;

  // Extra bonus states
  List<ExtraBonusState> _extraBonusStates = [];
  List<ExtraBonusState> get extraBonusStates => _extraBonusStates;

  // Internal state variables
  bool _isSigned = false;
  bool _isToday = false;
  bool _isGainVip = false;
  int _vipDay = 0;
  int _award = 0;
  int _pendingActivityId = 0;
  int _pendingActivityValueId = 0;

  // Event callbacks (to be set by the UI)
  Function(int)? onShowRewardSuccess;
  Function(int)? onShowOneDayPass;
  Function(ExtraCheckIn7Data)? onShowVipRewardDialog;
  Function()? onShowSevenDaysChallengeDialog;
  Function(String)? onNavigateToLogin;
  Function(String)? onLaunchSocialUrl;

  RewardProvider() {
    loadInitialData();
  }

  /// 加載初始數據
  Future<void> loadInitialData() async {
    _isLoading = true;

    // 更新用戶金幣
    await refreshBonus();

    // 更新任務列表
    await refreshTask();

    _isLoading = false;
    notifyListeners();
  }

  /// 更新任務咧表
  Future<void> refreshTask() async {
    ActivityInfoModel item = ActivityInfoModel();
    List<TaskInfoModel> items = [];
    item = await api.loadActivityInfo();
    items = item.info;
    if (items.isEmpty) return;
    for (var taskInfo in items) {
      switch (taskInfo.activity_name) {
        case '签到任务':
          _refreshSignFromTaskInfo(taskInfo);
          break;
        //新手任務 -> Login 登錄獎勵
        case '新手任务':
          _refreshNewUserLoginFromTaskInfo(taskInfo);
          break;
        case '日常任务':
          _refreshWatchEpTaskFromTaskInfo(taskInfo);
          break;
        // 社群按讚獎勵，固定第一個為FB，第二個為Tiktok
        case '社群追蹤任務':
          _refreshSocialTasksFromTaskInfo(taskInfo);
          break;
        default:
          debugPrint('Unknown task type: ${taskInfo.activity_name}');
      }
    }
  }

  /// 刷新簽到任務數據
  /// 參考 RewardViewModel.refreshSign()
  void _refreshSignFromTaskInfo(TaskInfoModel taskInfo) {
    final signInfoDetail = taskInfo.sign_in_task;
    _signDaysTitle = signInfoDetail.sign_info.sign_days.toString();

    // 構建簽到項目列表
    _signItems = _buildSignItemBeans(signInfoDetail);

    // 更新簽到狀態
    _updateSignState();

    debugPrint('✅ Sign task refreshed: $_signDaysTitle days');
  }

  /// 刷新觀看任務數據
  /// 參考 RewardViewModel.refreshWatchEpTask()
  void _refreshWatchEpTaskFromTaskInfo(TaskInfoModel taskInfo) {
    if (taskInfo.activity_info.isEmpty) return;

    final beans = <ActivityValueBean>[];
    final activityValues = <ActivityValueData>[];

    // 限制最多 5 個觀看任務
    for (
      int i = 0;
      i < _maxWatchEpItems && i < taskInfo.activity_info.length;
      i++
    ) {
      final detail = taskInfo.activity_info[i];

      // 將 TaskDetailModel 轉換為 ActivityValueData
      final activityValueData = ActivityValueData(
        activityId: detail.activity_id,
        activityValueId: detail.activity_value_id,
        activityValue: detail.activity_value,
        award: detail.award,
        status: detail.status,
        count: detail.count,
      );

      activityValues.add(activityValueData);
      beans.add(ActivityValueBean(activityValue: activityValueData));

      debugPrint(
        'Watch task [$i]: ${detail.activity_value_title}, status=${detail.status}, count=${detail.count}/${detail.activity_value}',
      );
    }

    _watchEpItems = beans;
    _refreshExtraBonus(activityValues);

    debugPrint(
      '✅ Watch episode task refreshed: ${_watchEpItems.length} items loaded',
    );
  }

  /// 刷新新手任務數據
  /// 參考 RewardViewModel.refreshNewUserLogin()
  void _refreshNewUserLoginFromTaskInfo(TaskInfoModel taskInfo) {
    if (taskInfo.activity_info.isEmpty) return;

    // 處理新手任務的第一個任務（登入任務）
    final loginTask = taskInfo.activity_info[0];

    _loginTaskState = SocialTaskState(
      award: loginTask.award,
      isCompleted: loginTask.status == 2, // status: 0=未完成, 1=可領取, 2=已完成
      status: loginTask.status,
      activityId: taskInfo.activity_id,
      activityValueId: loginTask.activity_value_id,
      content: loginTask.content,
    );

    debugPrint(
      '✅ New user login task refreshed: award=${loginTask.award}, status=${loginTask.status}, activityId=${taskInfo.activity_id}',
    );
  }

  /// 刷新社交任務數據
  /// 參考 RewardViewModel.refreshSocialTasks()
  void _refreshSocialTasksFromTaskInfo(TaskInfoModel taskInfo) {
    if (taskInfo.activity_info.length < 2) return;

    // Facebook 任務（第一個）
    final facebookTask = taskInfo.activity_info[0];
    _facebookTaskState = SocialTaskState(
      award: facebookTask.award,
      status: facebookTask.status,
      isCompleted: facebookTask.status == 2,
      activityId: taskInfo.activity_id,
      activityValueId: facebookTask.activity_value_id,
      content: facebookTask.content,
    );

    // TikTok 任務（第二個）
    final tiktokTask = taskInfo.activity_info[1];
    _tiktokTaskState = SocialTaskState(
      award: tiktokTask.award,
      status: tiktokTask.status,
      isCompleted: tiktokTask.status == 2,
      activityId: taskInfo.activity_id,
      activityValueId: tiktokTask.activity_value_id,
      content: tiktokTask.content,
    );

    debugPrint(
      '✅ Social tasks refreshed: Facebook=${facebookTask.status}, TikTok=${tiktokTask.status}, activityId=${taskInfo.activity_id}',
    );
  }

  /// 處理 Facebook 任務點擊
  Future<void> handleFacebookTaskClick(BuildContext context) async {
    if (_facebookTaskState.status == 2) {
      // 任務已完成，不做任何操作
      Fluttertoast.showToast(msg: 'Task already completed');
      return;
    }

    // 狀態不等於 2，打開 Facebook 頁面
    const facebookUrl =
        'https://www.facebook.com/people/Dashflix-Good-Short-Dramas/61571088630405/';

    // 先打開網頁，然後領取獎勵
    await _launchUrl(facebookUrl);
    // 打開網頁後，調用 API 領取獎勵
    await api.doClaimSocialTaskAward(
      activityId: _facebookTaskState.activityId.toString(),
      activityValueId: _facebookTaskState.activityValueId.toString(),
    );
  }

  /// 處理簽到點擊
  void handleSignClick() {
    if (!_isSigned && _isToday) {
      // TODO: 實現簽到 API 調用
      // DayTaskSingleton.getInstance().ReqSign(info.activity_id)
      debugPrint('Handling sign click');
    }
  }

  /// 處理登錄任務點擊
  /// 0 : 為登入跳轉登入頁，1 : 已登入領取獎勵，2 : 已領取獎勵不動作
  Future<void> handleLoginTaskClick(BuildContext context) async {
    if (_loginTaskState.status == 2) {
      // 任務已完成，不做任何操作
      Fluttertoast.showToast(msg: 'Task already completed');
      return;
    }

    if (_loginTaskState.status == 0) {
      Get.to(
        ChangeNotifierProvider(
          create: (context) => SignInProvider(),
          child: SignInPage(),
        ),
      );
      return;
    }

    if (_loginTaskState.status == 1) {
      // 可領取，調用 API
      await _claimLoginTaskReward(context);
    }
  }

  /// 處理 TikTok 任務點擊
  Future<void> handleTiktokTaskClick(BuildContext context) async {
    if (_tiktokTaskState.status == 2) {
      // 任務已完成，不做任何操作
      Fluttertoast.showToast(msg: 'Task already completed');
      return;
    }

    // 狀態不等於 2，打開 TikTok 頁面
    const tiktokUrl = 'https://www.tiktok.com/@dashflixph';

    // 先打開網頁，然後領取獎勵
    await _launchUrl(tiktokUrl);
    // 打開網頁後，調用 API 領取獎勵
    await api.doClaimSocialTaskAward(
      activityId: _tiktokTaskState.activityId.toString(),
      activityValueId: _tiktokTaskState.activityValueId.toString(),
    );
  }

  /// 領取登錄任務獎勵
  Future<void> _claimLoginTaskReward(BuildContext context) async {
    SmartDialog.showLoading();
    try {
      final result = await api.awardClaim(
        activity_id: _loginTaskState.activityId,
        activity_value_id: _loginTaskState.activityValueId,
      );

      if (result.code == 200) {
        Fluttertoast.showToast(msg: 'Received ${_loginTaskState.award} Bonus!');
        // 刷新數據
        await loadInitialData();
      }
    } catch (e) {
      debugPrint('Error claiming login reward: $e');
      Fluttertoast.showToast(msg: 'Failed to claim reward');
    } finally {
      SmartDialog.dismiss();
    }
  }

  /// 領取社交任務獎勵
  Future<void> _claimSocialTaskReward(
    BuildContext context,
    SocialTaskState taskState,
  ) async {
    SmartDialog.showLoading();
    try {
      final result = await api.doClaimSocialTaskAward(
        activityId: taskState.activityId.toString(),
        activityValueId: taskState.activityValueId.toString(),
      );

      if (result.code == 200) {
        Fluttertoast.showToast(msg: 'Received ${taskState.award} Bonus!');
        // 刷新數據
        await loadInitialData();
        // 更新用戶資訊
        if (context.mounted) {
          final userProvider = context.read<UserProvider>();
          await userProvider.updateUserInformation();
        }
      }
    } catch (e) {
      debugPrint('Error claiming social reward: $e');
      Fluttertoast.showToast(msg: 'Failed to claim reward');
    } finally {
      SmartDialog.dismiss();
    }
  }

  /// 當用戶從外部頁面返回時調用
  /// 用於檢查並領取待處理的社交任務獎勵
  Future<void> onReturnFromExternalPage(BuildContext context) async {
    if (_pendingActivityId != 0 && _pendingActivityValueId != 0) {
      // 等待一段時間讓後端更新狀態
      await Future.delayed(Duration(seconds: 1));

      // 重新加載活動資訊
      await loadInitialData();

      // 檢查任務狀態是否變為可領取
      // 如果是，自動領取獎勵
      SocialTaskState? taskState;
      if (_facebookTaskState.activityId == _pendingActivityId &&
          _facebookTaskState.activityValueId == _pendingActivityValueId) {
        taskState = _facebookTaskState;
      } else if (_tiktokTaskState.activityId == _pendingActivityId &&
          _tiktokTaskState.activityValueId == _pendingActivityValueId) {
        taskState = _tiktokTaskState;
      }

      if (taskState != null && taskState.status == 1) {
        await _claimSocialTaskReward(context, taskState);
      }

      _pendingActivityId = 0;
      _pendingActivityValueId = 0;
    }
  }

  /// 處理額外獎勵點擊
  void handleExtraBonusClick(ExtraBonusState state) {
    if (state.canClaim) {
      _award = state.award;
      // TODO: 實現獎勵 API 調用
      // DayTaskSingleton.getInstance().ReqAward(state.activityId, state.activityValueId)
      debugPrint('Claiming extra bonus: ${state.award}');
    }
  }

  /// 格式化登錄任務標題
  String getFormattedLoginTaskTitle() {
    return '${_loginTaskState.award} Bonus';
  }

  /// 格式化 Facebook 任務標題
  String getFormattedFacebookTaskTitle() {
    return '${_facebookTaskState.award} Bonus';
  }

  /// 格式化 TikTok 任務標題
  String getFormattedTiktokTaskTitle() {
    return '${_tiktokTaskState.award} Bonus';
  }

  /// 格式化 VIP 內容
  String getFormattedVipContent() {
    return '$_vipDay Day Pass';
  }

  /// 格式化簽到天數標題
  String getFormattedSignDaysTitle(int signDays) {
    return 'Check In Streak: $signDays Days';
  }

  // Private methods

  /// 打開外部 URL
  Future<void> _launchUrl(String urlString) async {
    try {
      final url = Uri.parse(urlString);
      if (await canLaunchUrl(url)) {
        await launchUrl(url, mode: LaunchMode.externalApplication);
      } else {
        Fluttertoast.showToast(msg: 'Cannot open URL: $urlString');
        debugPrint('Cannot launch URL: $urlString');
      }
    } catch (e) {
      Fluttertoast.showToast(msg: 'Failed to open URL');
      debugPrint('Error launching URL: $e');
    }
  }

  void _updateSignState() {
    _signState = SignState(
      isSigned: _isSigned,
      isToday: _isToday,
      canSign: !_isSigned && _isToday,
    );
    notifyListeners();
  }

  /// 刷新用戶金幣數量
  Future<void> refreshBonus() async {
    UserProvider userbase = await api.loadUserInformation();

    final formatter = NumberFormat('#,###');
    _bonusText = formatter.format(userbase.bonus);
    _bonusEndTimeText =
        'You have ${userbase.expiringBonusCount} bonuses, which will expire in ${userbase.bonusExpireDays} days.';
  }

  /// 構建簽到項目列表
  /// 參考 RewardViewModel.buildSignItemBeans()
  List<SignItemBean> _buildSignItemBeans(TaskSignInModel signInfoDetail) {
    final beans = <SignItemBean>[];

    for (int i = 0; i < signInfoDetail.sign_calendar.length; i++) {
      final calendar = signInfoDetail.sign_calendar[i];

      // 將所有天數（包括第 7 天）都加入 signItems
      // 注意：這裡使用 TaskSignInDailyModel，與 Android 版本的數據結構對應
      beans.add(SignItemBean(signCalendar: calendar));

      // 如果是第 7 天，更新 VIP 相關狀態
      if (i == _vipDayIndex) {
        _isSigned = calendar.sign_status != 0;
        _isGainVip = calendar.ad_award_claimed == 1;
        _vipDay = calendar.ad_daily_pass;
        _isToday =
            signInfoDetail.sign_info.sign_status == 0 &&
            signInfoDetail.sign_info.sign_days + 1 == calendar.activity_value;
      }
    }

    return beans;
  }

  /// 刷新觀看任務
  void refreshWatchEpTask(List<ActivityValueData> activityValues) {
    final beans = <ActivityValueBean>[];

    for (int i = 0; i < _maxWatchEpItems && i < activityValues.length; i++) {
      beans.add(ActivityValueBean(activityValue: activityValues[i]));
    }

    _watchEpItems = beans;
    _refreshExtraBonus(activityValues);
  }

  void _refreshExtraBonus(List<ActivityValueData> activityValues) {
    final states = <ExtraBonusState>[];

    for (int i = 0; i < activityValues.length; i++) {
      final itemValue = activityValues[i];
      final isCompleted = itemValue.status == 2;

      if (i < 5) {
        states.add(
          ExtraBonusState(
            index: i,
            award: itemValue.award,
            isCompleted: isCompleted,
            canClaim: false,
            activityId: itemValue.activityId,
            activityValueId: itemValue.activityValueId,
          ),
        );
      } else if (i == 5) {
        final isAllCompleted =
            activityValues[4].activityValue == activityValues[4].count;
        states.add(
          ExtraBonusState(
            index: i,
            award: itemValue.award,
            isCompleted: isCompleted,
            canClaim: isAllCompleted && itemValue.status == 1,
            isExtraBonus: true,
            activityId: itemValue.activityId,
            activityValueId: itemValue.activityValueId,
          ),
        );
      }
    }

    _extraBonusStates = states;
    notifyListeners();
  }

  /// 刷新登錄任務（舊方法，保留以防其他地方使用）
  void refreshNewUserLogin(List<ActivityValueData> activityValues) {
    if (activityValues.isEmpty) return;

    final value = activityValues[0];

    _loginTaskState = SocialTaskState(
      award: value.award,
      status: value.status,
      isCompleted: value.status == 2,
      activityId: value.activityId,
      activityValueId: value.activityValueId,
      content: '',
    );
    notifyListeners();
  }

  /// 刷新社交任務（舊方法，保留以防其他地方使用）
  void refreshSocialTasks(List<ActivityValueData> activityValues) {
    if (activityValues.length >= 2) {
      _facebookTaskState = SocialTaskState(
        award: activityValues[0].award,
        status: activityValues[0].status,
        isCompleted: activityValues[0].status == 2,
        activityId: activityValues[0].activityId,
        activityValueId: activityValues[0].activityValueId,
        content: '',
      );

      _tiktokTaskState = SocialTaskState(
        award: activityValues[1].award,
        status: activityValues[1].status,
        isCompleted: activityValues[1].status == 2,
        activityId: activityValues[1].activityId,
        activityValueId: activityValues[1].activityValueId,
        content: '',
      );
      notifyListeners();
    }
  }

  /// 簽到成功回調
  void onSignSuccess(int expireTime) {
    onShowOneDayPass?.call(expireTime);
  }

  /// 獎勵成功回調
  void onRewardSuccess() {
    onShowRewardSuccess?.call(_award);
    _award = 0;
  }

  @override
  void dispose() {
    // Clean up resources
    super.dispose();
  }

  // 點擊: 觀看廣告簽到
  void didPressedWatchAd(TaskInfoModel info, TaskSignInDailyModel daily) {
    googleAdManager.launch(
      didWatchedAd: () {
        SmartDialog.showLoading();
        api.didWatchAdvertisement(
          activity_id: info.activity_id,
          activity_value_id: daily.activity_value_id,
        );
        SmartDialog.dismiss();

        // 僅本地更新簽到狀態
        daily.sign_status = 1;
        notifyListeners();
      },
      didFailedPlayAd: () {
        //
      },
    );
  }

  // 點擊: 直接簽到
  void didPressedSignIn(TaskInfoModel info, TaskSignInDailyModel daily) {
    print('didPressedSignIn');
    api
        .doSign(
          activity_id: info.activity_id,
          activity_value_id: daily.activity_value_id,
        )
        .then((item) {
          // 僅本地更新簽到狀態
          daily.sign_status = 1;
          notifyListeners();
        });
  }

  // 點擊:
  void didPressedToDo(TaskInfoModel info, TaskDetailModel detail) {
    print('didPressedToDo');
  }

  // 點擊: 廣告任務 => 跳轉至首頁
  void didPressedToDoWatchAd(BuildContext context) {
    context.read<RootProvider>().changePage(0);
  }
}

// ============================================================================
// Data Classes
// ============================================================================

/// 簽到狀態
class SignState {
  final bool isSigned;
  final bool isToday;
  final bool canSign;

  SignState({
    required this.isSigned,
    required this.isToday,
    required this.canSign,
  });
}

/// 任務狀態
class TaskState {
  final int award;
  final int status;
  final bool isCompleted;

  TaskState({
    required this.award,
    required this.status,
    required this.isCompleted,
  });
}

/// 社交任務狀態（包含完整的任務數據用於 API 調用）
class SocialTaskState {
  final int award;
  final int status;
  final bool isCompleted;
  final int activityId;
  final int activityValueId;
  final String content; // 用於存儲跳轉 URL

  SocialTaskState({
    required this.award,
    required this.status,
    required this.isCompleted,
    required this.activityId,
    required this.activityValueId,
    required this.content,
  });
}

/// 額外獎勵狀態
class ExtraBonusState {
  final int index;
  final int award;
  final bool isCompleted;
  final bool canClaim;
  final bool isExtraBonus;
  final int activityId;
  final int activityValueId;

  ExtraBonusState({
    required this.index,
    required this.award,
    required this.isCompleted,
    required this.canClaim,
    this.isExtraBonus = false,
    required this.activityId,
    required this.activityValueId,
  });
}

/// 簽到項目 Bean
/// 對應 Android 版本的 SignItemXAdapter.SignItemBean
class SignItemBean {
  final TaskSignInDailyModel signCalendar;

  SignItemBean({required this.signCalendar});
}

/// 活動值 Bean
class ActivityValueBean {
  final ActivityValueData activityValue;

  ActivityValueBean({required this.activityValue});
}

// ============================================================================
// API Data Models (需要根據實際 API 調整)
// ============================================================================

/// 用戶基本數據
class UserBaseData {
  final int bonus;
  final int expiringBonusCount;
  final int bonusExpireDays;

  UserBaseData({
    required this.bonus,
    required this.expiringBonusCount,
    required this.bonusExpireDays,
  });
}

/// 簽到詳情
class SignInfoDetail {
  final SignInfo signInfo;
  final List<SignCalendarData> signCalendar;

  SignInfoDetail({required this.signInfo, required this.signCalendar});
}

/// 簽到信息
class SignInfo {
  final int signDays;
  final int signStatus;

  SignInfo({required this.signDays, required this.signStatus});
}

/// 簽到日曆數據
class SignCalendarData {
  final int signStatus;
  final int adAwardClaimed;
  final int adDailyPass;
  final int activityValue;
  final int award;

  SignCalendarData({
    required this.signStatus,
    required this.adAwardClaimed,
    required this.adDailyPass,
    required this.activityValue,
    required this.award,
  });
}

/// 活動值數據
class ActivityValueData {
  final int activityId;
  final int activityValueId;
  final int activityValue;
  final int award;
  final int status;
  final int count;

  ActivityValueData({
    required this.activityId,
    required this.activityValueId,
    required this.activityValue,
    required this.award,
    required this.status,
    required this.count,
  });
}

/// Extra Check-In 7 數據
class ExtraCheckIn7Data {
  final int vipDays;
  final int bonus;

  ExtraCheckIn7Data({required this.vipDays, required this.bonus});
}
