import 'package:dashflix/config.dart';
import 'package:dashflix/root/profile/profile_provider.dart';
import 'package:dashflix/root/root_provider.dart';
import 'package:dashflix/utils/colors.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:dashflix/utils/utils.dart';
import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/digiplus_widgets/navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: ListView(
        padding: EdgeInsets.symmetric(horizontal: 16),
        children: [
          //
          DigiPlusNavigationBar(local(context).profile),
          16.heightSpace(),

          //
          Row(
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(8)),
                ),
                clipBehavior: Clip.hardEdge,
                child: Image.asset('assets/images/logo/logo_app.png'),
              ),
              SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(local(context).visitor, style: inter500_16),
                  8.heightSpace(),
                  Text('ID: 123123123', style: inter400_10),
                ],
              ),
              Spacer(),
              GestureDetector(
                onTap: () {
                  context.read<ProfileProvider>().didPressedSignIn();
                },
                child: Container(
                  width: 94,
                  height: 36,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: Color(0xFF3A3A3A), width: 1),
                  ),
                  alignment: Alignment.center,
                  child: Text(local(context).sign_in, style: inter500_14),
                ),
              ),
            ],
          ),
          SizedBox(height: 24),

          //
          Container(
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
                      Text(local(context).my_account, style: inter900_20),
                      GestureDetector(
                        onTap: () {
                          context.read<ProfileProvider>().didPressedDetail();
                        },
                        child: Row(
                          children: [
                            Text(local(context).details, style: inter500_16),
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
                SizedBox(
                  height: 52,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            1234.formatThousandsPlaceholder(),
                            style: inter700_18,
                          ),
                          Text(local(context).bonus, style: inter400_10),
                        ],
                      ),
                      GestureDetector(
                        onTap: () {
                          context.read<RootProvider>().changePage(3);
                        },
                        child: Container(
                          width: 100,
                          height: 32,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(18)),
                            color: COLOR_SECONDARY,
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            local(context).top_up,
                            style: inter500_14,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 16),

          // 下半部功能列表
          Column(
            children: [
              initCell(
                'menu_clock_24',
                local(context).watch_history,
                onTap: () {
                  context.read<ProfileProvider>().didPressedWatchHistory();
                },
              ),
              initCell(
                'menu_eyes_24',
                local(context).my_list,
                onTap: () {
                  context.read<ProfileProvider>().didPressedMyList();
                },
              ),
              initCell(
                'menu_headphone_24',
                local(context).feedback,
                onTap: () {
                  context.read<ProfileProvider>().didPressedFeedback(context);
                },
              ),
              initCell(
                'menu_mail_24',
                local(context).inbox,
                onTap: () {
                  context.read<ProfileProvider>().didPressedInbox();
                },
              ),
              initCell(
                'menu_gear_24',
                local(context).settings,
                onTap: () {
                  context.read<ProfileProvider>().didPressedSetting();
                },
              ),
              initCell(
                'menu_info_24',
                local(context).version_info,
                description: 'V$APP_VERSION',
                onTap: () {
                  context.read<ProfileProvider>().didPressedVersionInfo();
                },
              ),
            ],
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
