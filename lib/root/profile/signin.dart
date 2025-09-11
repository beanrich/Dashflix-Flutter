import 'package:dashflix/utils/colors.dart';
import 'package:dashflix/utils/property_declaration.dart';
import 'package:dashflix/utils/navigation_bar.dart';
import 'package:flutter/material.dart';

class SignInPage extends StatelessWidget {
  const SignInPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR_PRIMARY,
      body: Stack(
        children: [
          // 背景圖
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Image.asset(
              'assets/images/profile/background_top.png',
              fit: BoxFit.contain,
            ),
          ),

          //
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                //
                DigiPlusNavigationBar('Sign in', showRightClose: true),

                // 內容區塊
                Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(height: 24),
                    Image.asset('assets/images/logo/logo_horizontal.png'),
                    SizedBox(height: 12),
                    Image.asset('assets/images/logo/logo_enjoy.png'),
                    SizedBox(height: 40),
                    Image.asset('assets/images/signin/ad_phone.png'),

                    // 三種登錄方式
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        initCell(
                          'icon_facebook_24',
                          'Continue with Facebook',
                          titleColor: const Color(0xFF1877F2),
                          () {
                            print(100);
                          },
                        ),
                        SizedBox(height: 12),
                        initCell('icon_google_24', 'Continue with Google', () {
                          print(200);
                        }),
                        SizedBox(height: 12),
                        // if (Platform.isIOS)
                        initCell('icon_apple_24', 'Continue with Apple', () {
                          print(300);
                        }),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),

          // 最底部: 產權宣告
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: DigiPlusPropertyDeclaration(),
          ),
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
          children: [
            Image.asset('assets/images/signin/$image.png'),
            SizedBox(width: 12),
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
