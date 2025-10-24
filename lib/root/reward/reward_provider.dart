import 'dart:io';

import 'package:dashflix/apis/api_interface.dart';
import 'package:dashflix/manager/ad_manager.dart';
import 'package:dashflix/manager/news_manager.dart';
import 'package:dashflix/models/activity_info_model.dart';
import 'package:dashflix/models/advertisement/google_ad_config_model.dart';
import 'package:dashflix/models/reward/task_block_model.dart';
import 'package:dashflix/models/reward/task_detail_model.dart';
import 'package:dashflix/models/reward/task_info_model.dart';
import 'package:dashflix/models/reward/task_sign_in_model.dart';
import 'package:dashflix/models/reward/task_sign_in_daily_model.dart';
import 'package:dashflix/root/root_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

/// 獎勵頁面狀態管理 Provider
class RewardProvider extends ChangeNotifier {
  // 活動訊息
  ActivityInfoModel item = ActivityInfoModel();
  List<TaskInfoModel> items = [];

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

  // 金幣數量
  String _bonusText = '0';
  String get bonusText => _bonusText;

  //金幣到期時間
  String _bonusEndTimeText = '';
  String get bonusEndTimeText => _bonusEndTimeText;

  // Sign state
  SignState _signState = SignState(
    isSigned: false,
    isToday: false,
    canSign: false,
  );
  SignState get signState => _signState;

  // VIP state
  VipState _vipState = VipState(isGainVip: false, vipDay: 0, canClaim: false);
  VipState get vipState => _vipState;

  // Task states
  TaskState _loginTaskState = TaskState(
    award: 0,
    status: 0,
    isCompleted: false,
  );
  TaskState get loginTaskState => _loginTaskState;

  TaskState _facebookTaskState = TaskState(
    award: 0,
    status: 0,
    isCompleted: false,
  );
  TaskState get facebookTaskState => _facebookTaskState;

  TaskState _tiktokTaskState = TaskState(
    award: 0,
    status: 0,
    isCompleted: false,
  );
  TaskState get tiktokTaskState => _tiktokTaskState;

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
    initialize();
  }

  /// 初始化數據
  void initialize() {
    loadInitialData();
  }

  /// 加載初始數據
  void loadInitialData() async {
    _isLoading = true;

    //
    item = await api.loadActivityInfo();
    items = item.info;

    _isLoading = false;
    notifyListeners();
  }

  /// 刷新數據
  void refreshData() {
    loadInitialData();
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
  bool handleLoginTaskClick() {
    // TODO: 獲取實際的任務狀態
    if (_loginTaskState.status == 0) {
      onNavigateToLogin?.call('LoginViewFragment');
      return true;
    }
    return false;
  }

  /// 處理社交任務點擊
  bool handleSocialTaskClick(String url, int infoIndex) {
    // TODO: 獲取實際的任務狀態
    final status = infoIndex == 0
        ? _facebookTaskState.status
        : _tiktokTaskState.status;

    if (status == 2) {
      return false;
    } else {
      _handleSocialClickInternal(url, infoIndex);
      onLaunchSocialUrl?.call(url);
      return true;
    }
  }

  /// 處理社交任務結果
  void handleSocialResult() {
    if (_pendingActivityId != 0 && _pendingActivityValueId != 0) {
      // TODO: 實現 SNS 獎勵 API 調用
      // DayTaskSingleton.getInstance().ReqSnsAward(null, _pendingActivityId, _pendingActivityValueId)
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

  void _handleSocialClickInternal(String url, int infoIndex) {
    // TODO: 獲取實際的任務數據
    final award = infoIndex == 0
        ? _facebookTaskState.award
        : _tiktokTaskState.award;
    final status = infoIndex == 0
        ? _facebookTaskState.status
        : _tiktokTaskState.status;

    if (status != 2) {
      _award = award;
      // Store pending activity IDs for later use
      // _pendingActivityId = value.activity_id;
      // _pendingActivityValueId = value.activity_value_id;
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

  void _updateVipState() {
    _vipState = VipState(
      isGainVip: _isGainVip,
      vipDay: _vipDay,
      canClaim: !_isGainVip,
    );
    notifyListeners();
  }

  /// 刷新用戶基本信息
  void refreshUserBase(UserBaseData userBase) {
    final formatter = NumberFormat('#,###');
    _bonusText = formatter.format(userBase.bonus);

    final bonus = userBase.expiringBonusCount;
    final expireDays = userBase.bonusExpireDays;
    _bonusEndTimeText =
        'You have $bonus bonuses, which will expire in $expireDays days.';

    notifyListeners();
  }

  /// 刷新簽到信息
  void refreshSign(SignInfoDetail signInfoDetail) {
    _signDaysTitle = signInfoDetail.signInfo.signDays.toString();
    _signItems = _buildSignItemBeans(signInfoDetail);
    _updateSignState();
    _updateVipState();
  }

  List<SignItemBean> _buildSignItemBeans(SignInfoDetail signInfoDetail) {
    final beans = <SignItemBean>[];

    for (int i = 0; i < signInfoDetail.signCalendar.length; i++) {
      final calendar = signInfoDetail.signCalendar[i];

      // 將所有天數（包括第 7 天）都加入 signItems
      beans.add(SignItemBean(signCalendar: calendar));

      // 如果是第 7 天，更新 VIP 相關狀態
      if (i == _vipDayIndex) {
        _isSigned = calendar.signStatus != 0;
        _isGainVip = calendar.adAwardClaimed == 1;
        _vipDay = calendar.adDailyPass;
        _isToday =
            signInfoDetail.signInfo.signStatus == 0 &&
            signInfoDetail.signInfo.signDays + 1 == calendar.activityValue;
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

  /// 刷新登錄任務
  void refreshNewUserLogin(List<ActivityValueData> activityValues) {
    if (activityValues.isEmpty) return;

    final value = activityValues[0];
    if (value.status == 1) {
      _award = value.award;
      // TODO: 請求獎勵
      // DayTaskSingleton.getInstance().ReqAward(value.activityId, value.activityValueId)
    }

    _loginTaskState = TaskState(
      award: value.award,
      status: value.status,
      isCompleted: value.status != 0,
    );
    notifyListeners();
  }

  /// 刷新社交任務
  void refreshSocialTasks(List<ActivityValueData> activityValues) {
    if (activityValues.length >= 2) {
      _facebookTaskState = TaskState(
        award: activityValues[0].award,
        status: activityValues[0].status,
        isCompleted: activityValues[0].status != 0,
      );

      _tiktokTaskState = TaskState(
        award: activityValues[1].award,
        status: activityValues[1].status,
        isCompleted: activityValues[1].status != 0,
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

/// VIP 狀態
class VipState {
  final bool isGainVip;
  final int vipDay;
  final bool canClaim;

  VipState({
    required this.isGainVip,
    required this.vipDay,
    required this.canClaim,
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
class SignItemBean {
  final SignCalendarData signCalendar;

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
