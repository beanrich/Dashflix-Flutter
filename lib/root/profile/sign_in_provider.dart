import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:dashflix/apis/api_interface.dart';
import 'package:dashflix/models/user_provider.dart';
import 'package:dashflix/root/root_page.dart';
import 'package:dashflix/root/root_provider.dart';
import 'package:dashflix/utils/extension/string.dart';
import 'package:dashflix/utils/service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:provider/provider.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'package:http/http.dart' as http;

class SignInProvider extends ChangeNotifier {
  // 點擊: 臉書登錄
  void didPressedFacebookSignIn(BuildContext context) async {
    final LoginResult result = await FacebookAuth.instance.login();

    // 登錄失敗
    if (result.status != LoginStatus.success) {
      print('登錄失敗 或 用戶取消');
      return;
    }

    // 正常流程
    final AccessToken? accessToken = result.accessToken;

    if (accessToken == null) {
      Fluttertoast.showToast(msg: 'Sign-in failed, please try again later.');
      return;
    }

    var info = await FacebookAuth.instance.getUserData();

    // 測試
    // info['name'] = 'rommel';
    // info['email'] = 'xxx@gmail.com';

    //
    SmartDialog.showLoading();
    if (context.mounted) {
      userReadProvider(context).doFacebookSignIn(
        openId: info['id'],
        email: info['email'] ?? '',
        name: info['name'],
        avatarUrl: info['picture']?['data']?['url'] ?? '',
      );
    }
    SmartDialog.dismiss();

    //
    if (context.mounted) {
      jumpToRootPage(context);
    }
  }

  // 點擊: 谷歌登錄
  void didPressedGoogleSignIn() async {
    // 使用最简单的Google Sign-In配置
    // final GoogleSignIn googleSignIn = GoogleSignIn();

    // // 执行Google登录
    // final GoogleSignInAccount? googleAccount = await googleSignIn.signIn();

    // if (googleAccount != null) {
    //   print('Google登录成功');
    // }

    if (Platform.isIOS) {
      getGoogleAuthenticate();
    } else {
      try {
        unawaited(
          GoogleSignIn.instance
              .initialize(
                // clientId:
                //     '174879674929-ou836ghcj42d581kdegd4qvds436b227.apps.googleusercontent.com',
                serverClientId:
                    '174879674929-ou836ghcj42d581kdegd4qvds436b227.apps.googleusercontent.com',
              )
              .then((_) async {
                print('通過 step 1');
                getGoogleAuthenticate();
              }),
        );
      } catch (e) {
        print(e.toString());
        print('失敗');
      }
    }
  }

  // 執行Google 登錄
  void getGoogleAuthenticate() async {
    final GoogleSignIn googleSignIn = GoogleSignIn.instance;

    try {
      GoogleSignInAccount? info = await googleSignIn.authenticate();

      print('getGoogleAuthenticate 通過');

      //
      if (globalContext.mounted) {
        SmartDialog.showLoading();
        await userReadProvider(globalContext).doGoogleLogin(
          openId: info.id,
          email: info.email,
          avatar: info.photoUrl ?? '',
          name: info.displayName ?? '',
        );
        SmartDialog.dismiss();

        if (globalContext.mounted) {
          jumpToRootPage(globalContext);
        }
      }
    } catch (e) {
      print('getGoogleAuthenticate 失敗, ${e.toString()}');
      print('getGoogleAuthenticate 失敗, ${e.toString()}');
      print('getGoogleAuthenticate 失敗, ${e.toString()}');
    }
  }

  // 點擊: 蘋果登錄
  void didPressedAppleSignIn(BuildContext context) async {
    print('didPressedAppleLogin');

    // 防呆
    if (!Platform.isIOS) {
      Fluttertoast.showToast(msg: '不支持的平台');
      return;
    }

    // 蘋果登錄
    AuthorizationCredentialAppleID credential;
    try {
      credential = await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
      );
    } catch (e) {
      print('使用者中斷');
      return;
    }

    String userId = switch (credential.userIdentifier) {
      final id? when id.split('.').length > 1 => id.split('.')[1],
      final id? => id,
      _ => '',
    };
    String userName =
        (credential.givenName ?? '') + (credential.familyName ?? '');

    // 測試
    // userId = ''.random(16);
    // userName = ''.random(16);

    // 請求接口
    SmartDialog.showLoading();
    if (context.mounted) {
      userReadProvider(context).doAppleSignIn(
        openId: userId,
        email: credential.email ?? '',
        name: userName,
        authorizationCode: credential.authorizationCode,
        identityToken: credential.identityToken ?? '',
      );
    }
    SmartDialog.dismiss();

    //
    if (context.mounted) {
      jumpToRootPage(context);
    }
  }

  // 跳轉到主頁
  void jumpToRootPage(BuildContext context) {
    Get.offAll(
      ChangeNotifierProvider(
        create: (context) => RootProvider(),
        child: RootPage(),
      ),
    );
  }
}
