import 'package:dashflix/config.dart';
import 'package:dashflix/models/user_provider.dart';
import 'package:dashflix/root/profile/background_top_image.dart';
import 'package:dashflix/root/profile/profile_provider.dart';
import 'package:dashflix/root/root_provider.dart';
import 'package:dashflix/utils/colors.dart';
import 'package:dashflix/utils/digiplus_widgets/digiplus_loading.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:dashflix/utils/widgets/purple_gradient_button.dart';
import 'package:dashflix/utils/utils.dart';
import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/digiplus_widgets/digiplus_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    ProfileProvider readProvider = context.read<ProfileProvider>();

    return Scaffold(
      backgroundColor: COLOR_PRIMARY,
      body: Stack(
        children: [
          BackgroundTopImage(),
          ListView(
            padding: EdgeInsets.symmetric(horizontal: 16),
            children: [
              // 頂部: 標題
              DigiplusNavigationBar(
                local(context).profile,
                padding: EdgeInsets.zero,
              ),
              16.heightSpace(),

              // 頂部: 用戶訊息
              initHeaderView(readProvider, context),
              24.heightSpace(),

              // 中間: 我的帳號
              initInformationView(readProvider, context),
              16.heightSpace(),

              // 下半部: 功能列表
              Column(
                children: [
                  initCell(
                    'menu_clock_24',
                    local(context).watch_history,
                    onTap: () => readProvider.didPressedWatchHistory(),
                  ),
                  initCell(
                    'menu_eyes_24',
                    local(context).my_list,
                    onTap: () => readProvider.didPressedMyList(context),
                  ),
                  initCell(
                    'menu_headphone_24',
                    local(context).feedback,
                    onTap: () => readProvider.didPressedFeedback(context),
                  ),
                  initCell(
                    'menu_mail_24',
                    local(context).inbox,
                    onTap: () => readProvider.didPressedInbox(),
                  ),
                  initCell(
                    'menu_gear_24',
                    local(context).settings,
                    onTap: () => readProvider.didPressedSetting(),
                  ),
                  initCell(
                    'menu_info_24',
                    local(context).version_info,
                    description: 'V${packageInfo.version}',
                    onTap: () => readProvider.didPressedVersionInfo(),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  // 頂部: 用戶訊息
  Widget initHeaderView(ProfileProvider readProvider, BuildContext context) {
    var isVisitor = userWatchProvider(context).isVisitor;

    return !isVisitor
        ? initProfileView(readProvider, context)
        : Row(
            children: [
              Expanded(child: initProfileView(readProvider, context)),
              16.widthSpace(),

              // 登錄按鈕
              GestureDetector(
                onTap: () => readProvider.didPressedSignIn(),
                child: Container(
                  width: 94,
                  height: 36,
                  decoration: BoxDecoration(
                    color: Color(0xFF1C1D21),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: Color(0xFF3A3A3A), width: 1),
                  ),
                  alignment: Alignment.center,
                  child: Text(local(context).sign_in, style: inter500_14),
                ),
              ),
            ],
          );
  }

  // 頭像、暱稱、UID
  Widget initProfileView(ProfileProvider readProvider, BuildContext context) {
    // 已登錄: 展示暱稱
    // 未登錄: 展示 Guest
    UserProvider userProvider = userWatchProvider(context);
    var name = userProvider.isBindSocial == 1
        ? userProvider.nickname
        : local(context).guest;

    return Row(
      mainAxisSize: MainAxisSize.max,
      children: [
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(8)),
          ),
          clipBehavior: Clip.hardEdge,
          child: Image.asset('assets/images/logo/logo_app.png'),
        ),
        8.widthSpace(),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name.isEmpty ? local(context).visitor : name,
                style: inter500_16,
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
              8.heightSpace(),
              GestureDetector(
                onTap: () => readProvider.didPressedUID(context),
                child: Text(
                  'ID: ${userWatchProvider(context).uid}',
                  style: inter400_10_50,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // 中間: 我的帳號
  Widget initInformationView(
    ProfileProvider readProvider,
    BuildContext context,
  ) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: Color(0xFF24252A),
        borderRadius: BorderRadius.all(Radius.circular(4)),
      ),
      child: Column(
        children: [
          SizedBox(
            height: 52,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(local(context).my_account, style: inter700_18),
                GestureDetector(
                  onTap: () {
                    context.read<ProfileProvider>().didPressedDetail();
                  },
                  child: Row(
                    children: [
                      Text(local(context).details, style: inter400_12),
                      4.widthSpace(),
                      Image.asset(
                        'assets/images/utils/icon_arrow_forward_24.png',
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Container(height: 1, color: Color(0x15FFFFFF)),
          Container(
            height: 52,
            padding: EdgeInsets.only(left: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      userReadProvider(
                        context,
                      ).bonus.formatThousandsPlaceholder(),
                      style: inter700_18,
                    ),
                    Text(local(context).bonus, style: inter400_10),
                  ],
                ),

                // 充值按鈕
                PurpleGradientButton(
                  text: local(context).top_up,
                  width: 100,
                  height: 32,
                  onTap: () => readProvider.didPressedTopUp(context),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // 底部功能列
  Widget initCell(
    String logo,
    String title, {
    Function()? onTap,
    String? description,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 48,
        color: Colors.transparent,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Image.asset('assets/images/profile/$logo.png'),
                12.widthSpace(),
                Text(title, style: inter500_14),
              ],
            ),
            Row(
              children: [
                if (description != null)
                  Text(description, style: inter400_12_50),
                if (description != null) 4.widthSpace(),
                Image.asset('assets/images/utils/icon_arrow_forward_24.png'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
