import 'package:dashflix/models/user_provider.dart';
import 'package:dashflix/root/profile/background_top_image.dart';
import 'package:dashflix/root/profile/setting/setting_provider.dart';
import 'package:dashflix/utils/color_border_button.dart';
import 'package:dashflix/utils/colors.dart';
import 'package:dashflix/utils/digiplus_widgets/navigation_bar.dart';
import 'package:dashflix/utils/extension/double.dart';
import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:dashflix/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class SettingPage extends StatefulWidget {
  const SettingPage({super.key});

  @override
  SettingPageState createState() => SettingPageState();
}

class SettingPageState extends State<SettingPage> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  Future<void> didChangeAppLifecycleState(AppLifecycleState state) async {
    // 當 App 回到前景: 檢查推播設置是否已發生改變
    if (state == AppLifecycleState.resumed) {
      context.read<SettingProvider>().appDidAppear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR_PRIMARY,
      body: Stack(
        children: [
          BackgroundTopImage(),

          Column(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12),
                    child: DigiPlusNavigationBar(
                      local(context).settings,
                      showBack: true,
                      titleTextAlign: TextAlign.center,
                      // rightWidget: GestureDetector(
                      //   child: Container(
                      //     width: 32,
                      //     height: 32,
                      //     color: Colors.red,
                      //     child: Image.asset('assets/images/'),
                      //   ),
                      // ),
                    ),
                  ),

                  // 功能列表
                  ListView(
                    padding: EdgeInsets.zero,
                    shrinkWrap: true,
                    children: [
                      initCell(
                        local(context).privacy_policy,
                        style: 0,
                        onTap: () {
                          context
                              .read<SettingProvider>()
                              .didPressedPrivacyPolicy(context);
                        },
                      ),
                      initCell(
                        local(context).user_agreement,
                        style: 0,
                        onTap: () {
                          context
                              .read<SettingProvider>()
                              .didPressedUserAgreement(context);
                        },
                      ),
                      initCell(
                        local(context).feedback,
                        style: 2,
                        onTap: () {
                          context.read<SettingProvider>().didPressedFeedback();
                        },
                      ),
                      initCell(
                        local(context).delete_account,
                        style: 0,
                        onTap: () {
                          context
                              .read<SettingProvider>()
                              .didPressedDeleteAccount();
                        },
                      ),
                      initCell(
                        local(context).enable_push_notifications,
                        style: 1,
                        switchValue: context
                            .watch<SettingProvider>()
                            .isEnableNotification,
                        onTap: () {
                          context
                              .read<SettingProvider>()
                              .didPressedPushNotification();
                        },
                      ),
                    ],
                  ),
                ],
              ),

              // 按鈕: 登出
              if (context.watch<UserProvider>().isVisitor)
                Column(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      child: ColorBorderButton(
                        local(context).sign_out,
                        onTap: () {
                          context.read<SettingProvider>().doLogout(context);
                        },
                      ),
                    ),
                    (MediaQuery.of(context).padding.bottom + 16).heightSpace(),
                  ],
                ),
            ],
          ),
        ],
      ),
    );
  }

  // style
  // 0: 標題 + 右箭頭
  // 1: 標題 + 選擇開關
  // 2: 清除緩存專用
  Widget initCell(
    String title, {
    required int style,
    Function()? onTap,
    bool? switchValue,
  }) {
    return GestureDetector(
      onTap: () {
        if (style != 0 && style != 1) return;
        if (onTap != null) onTap();
      },
      child: Container(
        height: 48,
        padding: EdgeInsets.symmetric(horizontal: 16),
        color: Colors.transparent,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title, style: inter500_14),
            if (style == 0)
              Image.asset('assets/images/utils/icon_arrow_forward_24.png'),
            if (style == 1)
              Switch(
                value: switchValue ?? false,
                onChanged: null,
                activeTrackColor: Color(0xFF0BE1AF),
              ),
            if (style == 2)
              Row(
                children: [
                  Text(formatCacheSizeString(), style: inter400_12),
                  12.widthSpace(),
                  GestureDetector(
                    onTap: onTap,
                    child: Container(
                      width: 56,
                      height: 26,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(13),
                        gradient: LinearGradient(
                          colors: [Color(0xFF5718CC), Color(0xFF9459FF)],
                          begin: AlignmentGeometry.centerLeft,
                          end: AlignmentGeometry.centerRight,
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Text(local(context).clear, style: inter400_14),
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }

  // 格式化輸出: 緩存大小
  String formatCacheSizeString() {
    var cacheSize = context.read<SettingProvider>().cacheSize;

    return cacheSize == 0
        ? '0M'
        : NumberFormat.compactCurrency(
            decimalDigits: cacheSize >= 1000 ? 2 : 0,
            symbol: '',
          ).format(cacheSize).toString();
  }
}
