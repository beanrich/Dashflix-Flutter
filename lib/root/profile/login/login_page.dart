import 'dart:io';

import 'package:dashflix/root/profile/background_top_image.dart';
import 'package:dashflix/root/profile/login/login_provider.dart';
import 'package:dashflix/utils/colors.dart';
import 'package:dashflix/utils/digiplus_widgets/property_declaration.dart';
import 'package:dashflix/utils/digiplus_widgets/digiplus_navigation_bar.dart';
import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    var readProvider = context.read<LoginProvider>();

    return Scaffold(
      backgroundColor: COLOR_PRIMARY,
      body: Stack(
        children: [
          // 背景圖
          BackgroundTopImage(),

          //
          Positioned.fill(
            child: Column(
              children: [
                DigiplusNavigationBar.pop(local(context).sign_in),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  // 內容區塊
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      24.heightSpace(),
                      Image.asset('assets/images/logo/logo_horizontal.png'),
                      12.heightSpace(),
                      Image.asset('assets/images/logo/logo_enjoy.png'),
                      40.heightSpace(),
                      Image.asset('assets/images/signin/ad_phone.png'),

                      // 三種登錄方式
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          initCell(
                            'icon_facebook_24',
                            local(context).continue_with_facebook,
                            titleColor: const Color(0xFF1877F2),
                            () =>
                                readProvider.didPressedFacebookSignIn(context),
                          ),
                          12.heightSpace(),
                          initCell(
                            'icon_google_24',
                            local(context).continue_with_google,
                            () => readProvider.didPressedGoogleSignIn(),
                          ),
                          12.heightSpace(),
                          if (Platform.isIOS)
                            initCell(
                              'icon_apple_24',
                              local(context).continue_with_apple,
                              () => readProvider.didPressedAppleSignIn(context),
                            ),

                          // 臨時
                          12.heightSpace(),
                          initCell(
                            'icon_apple_24',
                            'test',
                            () => readProvider.test(context),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // 最底部: 產權宣告
          SafeArea(child: DigiplusPropertyDeclaration()),
        ],
      ),
    );
  }

  // 三方登錄按鈕
  Widget initCell(
    String image,
    String title,
    Function()? onTap, {
    Color titleColor = const Color(0xFF1F1F1F),
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 44,
        width: 288,
        padding: EdgeInsets.symmetric(vertical: 10, horizontal: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.all(Radius.circular(4)),
        ),
        child: Row(
          mainAxisAlignment: getLocalLanguage() == 'EN'
              ? MainAxisAlignment.start
              : MainAxisAlignment.center,
          children: [
            Image.asset('assets/images/signin/$image.png'),
            12.widthSpace(),
            Text(
              title,
              style: TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: 14,
                color: titleColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
