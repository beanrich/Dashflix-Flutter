import 'package:dashflix/manager/news_manager.dart';
import 'package:dashflix/root/profile/delete_account_page.dart';
import 'package:dashflix/root/profile/feedback_page.dart';
import 'package:dashflix/root/profile/feedback_provider.dart';
import 'package:dashflix/root/profile/simple_web_page.dart';
import 'package:dashflix/root/profile/user_agreement_page.dart';
import 'package:dashflix/utils/color_border_button.dart';
import 'package:dashflix/utils/colors.dart';
import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:dashflix/utils/digiplus_widgets/navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/instance_manager.dart';
import 'package:provider/provider.dart';

class AccountSettingPage extends StatefulWidget {
  const AccountSettingPage({super.key});

  @override
  AccountSettingPageState createState() => AccountSettingPageState();
}

class AccountSettingPageState extends State<AccountSettingPage> {
  bool didLogin = false;
  bool isEnablePushNotifications = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR_PRIMARY,
      body: SafeArea(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              //
              DigiPlusNavigationBar('Account Setting', showBack: true),

              //
              Column(
                children: [
                  28.heightSpace(),
                  SizedBox(
                    width: 104,
                    height: 104,
                    child: Stack(
                      children: [
                        Container(
                          margin: EdgeInsets.only(top: 8, left: 8),
                          width: 88,
                          height: 88,
                          decoration: BoxDecoration(
                            color: Colors.green,
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        Positioned(
                          right: 0,
                          bottom: 0,
                          child: Container(
                            width: 24,
                            height: 24,
                            color: Colors.blue,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 56,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('Miss Irving Towne', style: inter500_16),
                        4.heightSpace(),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 12,
                              height: 12,
                              color: Colors.green,
                            ),
                            2.widthSpace(),
                            Text('1687460906', style: inter400_10_50),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              //
              Expanded(
                child: Column(
                  children: [
                    initCell(
                      'Privacy Policy',
                      style: 1,
                      onTap: () => Get.to(
                        SimpleWebPage(
                          'Privacy Policy',
                          content: newsPrivacyPolicy.n_content,
                        ),
                      ),
                    ),
                    initCell(
                      'User Agreement',
                      style: 1,
                      onTap: () => Get.to(
                        SimpleWebPage(
                          'User Agreement',
                          content: newsUserAgreement.n_content,
                        ),
                      ),
                    ),
                    initCell(
                      'Feedback',
                      style: 1,
                      onTap: () {
                        Get.to(
                          ChangeNotifierProvider(
                            create: (_) => FeedbackProvider(),
                            child: FeedbackPage(),
                          ),
                        );
                      },
                    ),
                    initCell(
                      'Delete Account',
                      onTap: () => Get.to(DeleteAccountPage()),
                    ),
                    initCell(
                      'Enable Push Notifications',
                      style: 2,
                      switchValue: isEnablePushNotifications,
                      onChanged: (bool value) {
                        setState(() {
                          isEnablePushNotifications =
                              !isEnablePushNotifications;
                        });
                      },
                    ),
                    Spacer(),
                    ColorBorderButton(
                      didLogin ? 'Sign out' : 'Sign in',
                      onTap: () {
                        print(didLogin ? 'Sign out' : 'Sign in');
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // style 樣式與風格
  // 0: 圖 + 標題
  // 1: 圖 + 標題 + 向右箭頭
  // 2: 圖 + 標題 + 切換開關
  Widget initCell(
    String title, {
    int style = 0,
    bool switchValue = false,
    Function()? onTap,
    Function(bool value)? onChanged,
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
                Container(width: 24, height: 24, color: Colors.red),
                12.widthSpace(),
                Text(title, style: inter500_14),
              ],
            ),

            // 向右箭頭
            if (style == 1)
              Icon(
                Icons.keyboard_arrow_right_rounded,
                size: 24,
                color: Colors.white,
              ),

            // 切換開關
            if (style == 2) Switch(value: switchValue, onChanged: onChanged),
          ],
        ),
      ),
    );
  }
}
