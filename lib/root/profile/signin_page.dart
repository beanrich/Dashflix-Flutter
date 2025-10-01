import 'dart:async';
import 'dart:io';

// import 'package:app_tracking_transparency/app_tracking_transparency.dart';
import 'package:dashflix/apis/api_base.dart';
import 'package:dashflix/apis/api_interface.dart';
import 'package:dashflix/config.dart';
import 'package:dashflix/models/user_provider.dart';
import 'package:dashflix/root/profile/background_top_image.dart';
import 'package:dashflix/root/profile/facebook_config.dart';
import 'package:dashflix/root/root_page.dart';
import 'package:dashflix/root/root_provider.dart';
import 'package:dashflix/utils/colors.dart';
import 'package:dashflix/utils/digiplus_widgets/property_declaration.dart';
import 'package:dashflix/utils/digiplus_widgets/digiplus_navigation_bar.dart';
import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/utils.dart';
// import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/utils.dart';
import 'package:google_sign_in/google_sign_in.dart';
// import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:logger/web.dart';
import 'package:provider/provider.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

class SignInPage extends StatelessWidget {
  const SignInPage({super.key});

  @override
  Widget build(BuildContext context) {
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

                            () => didPressedFacebookLogin(),
                          ),
                          12.heightSpace(),
                          initCell(
                            'icon_google_24',
                            local(context).continue_with_google,
                            () => didPressedGoogleLogin(),
                          ),
                          12.heightSpace(),
                          if (Platform.isIOS)
                            initCell(
                              'icon_apple_24',
                              local(context).continue_with_apple,
                              () => didPressedAppleLogin(),
                            ),
                          12.heightSpace(),
                          initCell(
                            'icon_apple_24',
                            'Test',
                            () => testLogin(context),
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
          Positioned(
            left: 0,
            right: 0,
            bottom: MediaQuery.of(context).padding.bottom,
            child: DigiplusPropertyDeclaration(),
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

  // void cccc() async {
  //   FirebaseAuth.instance.authStateChanges().listen((User? user) {
  //     if (user != null) {
  //       print(user.uid);
  //     } else {
  //       print(user);
  //     }
  //   });
  // }

  // Future<UserCredential?> signInWithFacebook() async {
  //   // Trigger the sign-in flow
  //   final LoginResult loginResult = await FacebookAuth.instance.login();

  //   if (loginResult.accessToken == null) {
  //     return null;
  //   }

  //   // Create a credential from the access token
  //   final OAuthCredential facebookAuthCredential =
  //       FacebookAuthProvider.credential(
  //         loginResult.accessToken?.tokenString ?? '',
  //       );

  //   // Once signed in, return the UserCredential
  //   return FirebaseAuth.instance.signInWithCredential(facebookAuthCredential);
  // }

  // Future<UserCredential?> signInWithGoogle() async {
  //   // Trigger the authentication flow
  //   final GoogleSignInAccount? googleUser = await GoogleSignIn.instance
  //       .authenticate();

  //   if (googleUser == null) {
  //     return null;
  //   }

  //   // Obtain the auth details from the request
  //   final GoogleSignInAuthentication googleAuth = googleUser.authentication;

  //   // Create a new credential
  //   final credential = GoogleAuthProvider.credential(
  //     idToken: googleAuth.idToken,
  //   );

  //   // Once signed in, return the UserCredential
  //   return await FirebaseAuth.instance.signInWithCredential(credential);
  // }

  // Future<void> signInWithFacebook() async {
  //     try {

  //       final LoginResult result = await FlutterFacebookAuth.instance.login();

  //       if (result.status == LoginStatus.success) {
  //         final AccessToken accessToken = result.accessToken!;
  //         final OAuthCredential credential = FacebookAuthProvider.credential(accessToken.token);
  //         await FirebaseAuth.instance.signInWithCredential(credential);
  //         print("Signed in with Facebook successfully!");
  //       } else if (result.status == LoginStatus.cancelled) {
  //         print("Facebook login cancelled.");
  //       } else {
  //         print("Facebook login failed: ${result.message}");
  //       }
  //     } catch (e) {
  //       print("Error during Facebook login: $e");
  //     }
  //   }

  // 點擊: 臉書登錄
  void didPressedFacebookLogin() async {
    // signInWithFacebook();
    // return;

    await requestTrackingPermission();

    var log = Logger();

    // print('didPressedFacebookLogin');

    // print('didPressed Facebook Login');

    // // var d = await FacebookAuth.instance.getUserData();
    // // print(d);

    // return;

    // var result2 = await FacebookAuth.instance.accessToken;

    // print(result2?.tokenString ?? '無');
    // return;

    // final userData = await FacebookAuth.instance.getUserData(
    //   fields: 'name,email,picture',
    // );
    // print(userData.keys);
    // return;

    // FacebookAuth.instance.expressLogin();

    // 执行Facebook登录
    final LoginResult result = await FacebookAuth.instance.login(
      permissions: FacebookConfig.permissions,
    );

    // final result = await FacebookAuth.i.login(
    //   permissions: [
    //     'email',
    //     'public_profile',
    //     'user_birthday',
    //     'user_friends',
    //     'user_gender',
    //     'user_link',
    //   ],
    // );

    switch (result.status) {
      case LoginStatus.success:
        log.i('Facebook登录成功');
      case LoginStatus.cancelled:
        log.i('Facebook登录取消');
      case LoginStatus.failed:
        log.i('Facebook登录失敗');
      case LoginStatus.operationInProgress:
        log.i('Facebook登录正在进行中');
    }

    return;

    // ssww.accessToken
    // final LoginResult result = await FacebookAuth.i.login();
    // by default we request the email and the public profile
    // or FacebookAuth.i.login()

    // 登錄 Facebook 成功
    if (result.status == LoginStatus.success) {
      final AccessToken accessToken = result.accessToken!;

      print('一百');
      print(accessToken.tokenString);
      // accessToken
      // result.
      final user = await FacebookAuth.instance.getUserData();

      print(user['email']);
      print(user['name']);
      print(user['id']);
      print(user['picture']['data']['url']);

      //
      print('三百');
      return;
      Map<String, String> body = {};
      body['email'] = user['email'];
      body['headimgurl'] = user['picture']['data']['url'];
      body['nickname'] = user['name'];
      body['openid'] = user['id'];
      body['unionid'] = user['id'];
      body['avatarUrl'] = user['picture']['data']['url'];

      api.doFacebookLogin(body).then((item) {
        print(item);
      });
    } else {
      print(result.status);
      print(result.message);
      print('取消登錄');
    }
  }

  // 點擊: 谷歌登錄
  void didPressedGoogleLogin() async {
    print('didPressedGooglekLogin');
    // 安卓平台需要先傳入 serverClientId

    // launchGoogleLogin();
    // return;
    // if (Platform.isIOS) {
    //   launchGoogleLogin();
    // } else if (Platform.isAndroid) {

    // ----------
    try {
      unawaited(
        GoogleSignIn.instance
            .initialize(
              serverClientId:
                  '174879674929-o9etom99qnd30ocm0o558idsj06marc8.apps.googleusercontent.com',
              // clientId:
              //     '634821825892-bk0q9ok5ohmvu6mfdrc38lg2gj5ie0cq.apps.googleusercontent.com',
            )
            .then((_) async {
              // 使用最简单的Google Sign-In配置
              final GoogleSignIn googleSignIn = GoogleSignIn.instance;

              // 执行Google登录
              final GoogleSignInAccount? googleAccount = await googleSignIn
                  .authenticate();

              print(googleAccount?.id);
              print(googleAccount?.displayName);
            }),
      );
    } catch (e) {
      print(e.toString());
      print('失敗');
    }
    // ----------

    // String serverClientId = '';
    // String clientId = '';
    // if (Platform.isIOS) {
    //   serverClientId =
    //       '634821825892-uku7g6g8ovfp5a8v7l38t8tsaplccjem.apps.googleusercontent.com';
    // } else if (Platform.isAndroid) {
    //   clientId =
    //       '634821825892-tprtnq1d5624on1g38ofq5vah3letaub.apps.googleusercontent.com';
    //   // serverClientId =
    //   //     '174879674929-ou836ghcj42d581kdegd4qvds436b227.apps.googleusercontent.com';
    //   serverClientId =
    //       '634821825892-p9v1qmp7g9i2cjlcisqvpj94us1ghfho.apps.googleusercontent.com';
    // }

    // try {
    //   unawaited(
    //     GoogleSignIn.i
    //         .initialize(
    //           clientId: '',
    //           serverClientId:
    //               '174879674929-ou836ghcj42d581kdegd4qvds436b227.apps.googleusercontent.com',
    //         )
    //         .then((_) {
    //           launchGoogleLogin();
    //         }),
    //   );
    // } catch (e) {
    //   print(e.toString());
    //   print('失敗');
    // }
    // }

    // 使用最简单的Google Sign-In配置
    // final GoogleSignIn googleSignIn = GoogleSignIn();

    // // 执行Google登录
    // final GoogleSignInAccount? googleAccount = await googleSignIn.signIn();
  }

  // 拉起: 谷歌登入彈窗
  // void launchGoogleLogin() async {
  //   print('launchGoogleLogin');

  //   // try {
  //   //   var info = await GoogleSignIn.instance.authenticate();

  //   //   print('authenticate 成功');

  //   //   doGoogleLogin(
  //   //     openId: info.id,
  //   //     email: info.email,
  //   //     avatar: info.photoUrl ?? '',
  //   //     name: info.displayName ?? '',
  //   //   ).then((item) {
  //   //     if (item == null) return;
  //   //     print(item.uid);
  //   //     print('結束');
  //   //   });
  //   // } catch (e) {
  //   //   print(e.toString());
  //   //   print('authenticate 失敗');
  //   // }
  // }

  // 點擊: 蘋果登錄
  void didPressedAppleLogin() async {
    print('didPressedAppleLogin');

    // 防呆
    if (!Platform.isIOS) {
      Fluttertoast.showToast(msg: '不支持的平台');
      return;
    }

    final credential = await SignInWithApple.getAppleIDCredential(
      scopes: [
        AppleIDAuthorizationScopes.email,
        AppleIDAuthorizationScopes.fullName,
      ],
    );
    final userId = switch (credential.userIdentifier) {
      final id? when id.split('.').length > 1 => id.split('.')[1],
      final id? => id,
      _ => '',
    };
    final userName =
        (credential.givenName ?? '') + (credential.familyName ?? '');
    print(userId);
    print(userName);
    return
    // final credential = await SignInWithApple.getAppleIDCredential(
    //   scopes: [
    //     AppleIDAuthorizationScopes.email,
    //     AppleIDAuthorizationScopes.fullName,
    //   ],
    //   webAuthenticationOptions: WebAuthenticationOptions(
    //     // TODO: Set the `clientId` and `redirectUri` arguments to the values you entered in the Apple Developer portal during the setup
    //     clientId: 'de.lunaone.flutter.signinwithappleexample.service',
    //     redirectUri:
    //         // For web your redirect URI needs to be the host of the "current page",
    //         // while for Android you will be using the API server that redirects back into your app via a deep link
    //         // NOTE(tp): For package local development use (as described in `Development.md`)
    //         // Uri.parse('https://siwa-flutter-plugin.dev/')
    //         // true
    //         // ? Uri.parse('https://${window.location.host}/')
    //         Uri.parse(
    //           'https://flutter-sign-in-with-apple-example.glitch.me/callbacks/sign_in_with_apple',
    //         ),
    //   ),
    //   // TODO: Remove these if you have no need for them
    //   nonce: 'example-nonce',
    //   state: 'example-state',
    // );
    // ignore: avoid_print
    print(credential);
    return;

    // 獲取授權
    final credential2 = await SignInWithApple.getAppleIDCredential(
      scopes: [
        AppleIDAuthorizationScopes.email,
        AppleIDAuthorizationScopes.fullName,
      ],
    );

    print(credential2);
    // SignInWithAppleButton(
    //   onPressed: () async {
    //     final credential = await SignInWithApple.getAppleIDCredential(
    //       scopes: [
    //         AppleIDAuthorizationScopes.email,
    //         AppleIDAuthorizationScopes.fullName,
    //       ],
    //     );

    //     print(credential);

    //     // Now send the credential (especially `credential.authorizationCode`) to your server to create a session
    //     // after they have been validated with Apple (see `Integration` section for more information on how to do this)
    //   },
    // );
  }

  Future<void> requestTrackingPermission() async {
    // final TrackingStatus status =
    //     await AppTrackingTransparency.requestTrackingAuthorization();
    // // Handle the status: authorized, denied, notDetermined, restricted
    // if (status == TrackingStatus.authorized) {
    //   // User granted permission
    // } else {
    //   // User denied or restricted permission
    // }
  }

  //
  void testLogin(BuildContext context) async {
    SmartDialog.showLoading();
    var isSuccessed = await context.read<UserProvider>().doGoogleLogin(
      openId: 'openId',
      email: 'email',
      avatar: 'avatar',
      name: API_DEVICE_ID,
    );
    SmartDialog.dismiss();

    // 異常流程
    if (isSuccessed != true) {
      Fluttertoast.showToast(msg: 'Login Failure!');
      return;
    }

    //
    if (!context.mounted) return;

    //
    context.read<RootProvider>().changePage(0);

    // 正常流程
    Get.offAll(RootPage());
  }
}
