import 'dart:async';
import 'dart:io';

import 'package:dashflix/config.dart';
import 'package:dashflix/apis/api_interface.dart';
import 'package:dashflix/models/news_model.dart';
import 'package:dashflix/root/home/search/search_page.dart';
// import 'package:dashflix/root/profile/account_setting_page.dart';
import 'package:dashflix/root/profile/delete_account_page.dart';
import 'package:dashflix/root/profile/feedback/feedback_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:logger/logger.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';

class TestPage extends StatelessWidget {
  const TestPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('臨時性功能列表')),
      body: ListView(
        children: [
          initCell('loadHomeChannelList', api.loadHomeChannelList),
          initCell('getShowAdConfigV2', api.loadAdvertisementList),
          initCell('appleLogin', testAppleLogin),
          initCell('facebookLogin', testFacebookLogin),
          initCell('googleLogin', testGoogleLogin),
          initCell('loadUserInformation', api.loadUserInformation),
          initCell('showLoading', showLoading),
          initCell('loadAnnouncement', loadAnnouncement),
          // initCell('版本升級判斷', didPressedVersion),
          // initCell('判斷本地語言', checkLocalLanguage),
          // initCell('Facebook Login', didPressedFacebookLogin),
          // initCell('Google Login', didPressedGoogleLogin),
          // if (Platform.isIOS) initCell('Apple Login', didPressedAppleLogin),
          // initCell('API: /user/deviceLogin', doDeviceLogin),
          // initCell('API: /app/checkUpdateV2', getLatestVersion),
          // initCell('API: /user/logout', doLogout),
          // initCell('API: /user/userBase', loadUserInfo),
          // initCell('API: /column/zoneColumnListNew', didPressedHomeList),
          // initCell('API: /theater/theaterDetailNew', didPressedTheaterDetail),
          // initCell('API: /theater/toCollect', didPressedCollect),
          // initCell('API: /theater/cancelCollect', didPressedCancelCollect),
          // initCell('API: /news/newsDetail', didPressedLoadNews),
          // initCell('Delete Account', () => Get.to(DeleteAccountPage())),
          // // initCell('Feedback', () => Get.to(FeedbackPage())),
          // initCell('Account Setting', () => Get.to(AccountSettingPage())),
          // initCell('Search', () => Get.to(SearchPage())),
        ],
      ),
    );
  }

  //
  Widget initCell(String title, Function()? opTap) {
    return GestureDetector(
      onTap: opTap,
      child: Container(
        height: 52,
        alignment: Alignment.centerLeft,
        decoration: BoxDecoration(
          border: BoxBorder.all(color: Colors.grey, width: 1),
        ),
        padding: EdgeInsets.only(left: 8, right: 8),
        child: Text(title),
      ),
    );
  }

  void testAppleLogin() async {
    await api.doAppleLogin(
      openId: 'openId',
      email: 'email',
      name: 'name',
      authorizationCode: 'authorizationCode',
      identityToken: 'identityToken',
    );
  }

  void testFacebookLogin() async {
    await api.doFacebookLogin({});
  }

  void testGoogleLogin() async {
    await api.doGoogleLogin(
      openId: 'openId',
      email: 'email',
      avatar: 'avatar',
      name: 'name',
    );
  }

  // 點擊: 版本升級判斷
  void didPressedVersion() {
    print('didPressedVersion');

    var text = 'v3.9.9';
    text = text.replaceAll('v', '');
    text = text.replaceAll('V', '');

    var result = isNeedUpgrade(text);

    print(result ? '需要升級' : '不需升級');
  }

  // 判斷: 是否需要升級
  bool isNeedUpgrade(String targetVersion) {
    // 轉化本地版本號為 List<int>
    var currentSplit = APP_VERSION.split('.');
    List<int> currentValue = [];
    for (var i = 0; i < currentSplit.length; i++) {
      currentValue.add(int.tryParse(currentSplit[i]) ?? 0);
    }

    // 轉化目標版本號為 List<int>
    var targetSplit = targetVersion.split('.');
    List<int> targetValues = [];
    for (var i = 0; i < targetSplit.length; i++) {
      targetValues.add(int.tryParse(targetSplit[i]) ?? 0);
    }

    // 比較最高位
    if (targetValues[0] > currentValue[0]) {
      return true;
    }

    // 比較中間位
    if (targetValues[0] == currentValue[0]) {
      if (targetValues[1] > currentValue[1]) {
        return true;
      }

      // 比較最末位
      if (targetValues[1] == currentValue[1]) {
        if (targetValues[2] > currentValue[2]) {
          return true;
        }
      }
    }

    return false;
  }

  // 點擊: 蘋果登錄
  void didPressedAppleLogin() async {
    print('didPressed Apple Login');

    // 防呆
    if (!Platform.isIOS) {
      Fluttertoast.showToast(msg: '不支持的平台');
      return;
    }

    // 獲取授權
    final credential = await SignInWithApple.getAppleIDCredential(
      scopes: [
        AppleIDAuthorizationScopes.email,
        AppleIDAuthorizationScopes.fullName,
      ],
    );

    print(credential);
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

  // 點擊: 臉書登錄
  void didPressedFacebookLogin() async {
    print('didPressed Facebook Login');

    final LoginResult result = await FacebookAuth.instance.login();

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
    // print('didPressed Google Login');

    // // 安卓平台需要先傳入 serverClientId
    // if (Platform.isIOS) {
    //   launchGoogleLogin();
    // } else if (Platform.isAndroid) {
    //   try {
    //     unawaited(
    //       GoogleSignIn.instance
    //           .initialize(clientId: '', serverClientId: SERVER_CLIENT_ID)
    //           .then((_) {
    //             // Logger().i(i2.toString());
    //             print('開始？');
    //             launchGoogleLogin();
    //             // GoogleSignIn.instance.attemptLightweightAuthentication();
    //           }),
    //     );
    //   } catch (e) {
    //     print(e.toString());
    //     print('失敗');
    //   }
    // }
  }

  // 拉起: 谷歌登入彈窗
  void launchGoogleLogin() async {
    print('launchGoogleLogin');
    // try {
    //   var info = await GoogleSignIn.instance.authenticate();

    //   print('authenticate 成功');

    //   doGoogleLogin(
    //     openId: info.id,
    //     email: info.email,
    //     avatar: info.photoUrl ?? '',
    //     name: info.displayName ?? '',
    //   ).then((item) {
    //     if (item == null) return;
    //     print(item.uid);
    //     print('結束');
    //   });
    // } catch (e) {
    //   print(e.toString());
    //   print('authenticate 失敗');
    // }
  }

  // 獲取: 首頁劇集列表
  void didPressedHomeList() {
    api.loadHomeList().then((items) {
      if (items == null) return;

      for (var item in items) {
        // print(item.title);
        // print(item.list.first.column_title);
        // print(item.list.first.img_background_url);

        for (var oo in item.list) {
          print(oo.theater_id);
        }
      }
    });
  }

  // 獲取: 劇集詳情
  void didPressedTheaterDetail() {
    // doCollectEpisodes(isCollect: true, theaterId: '1041');
    // api.loadTheaterDetail('10001');
  }

  // 操作: 收藏劇集
  void didPressedCollect() {
    api.doCollectEpisodes(isCollect: true, theaterId: '1041');
  }

  // 操作: 取消收藏劇集
  void didPressedCancelCollect() {
    api.doCollectEpisodes(isCollect: false, theaterId: '1041');
  }

  //
  void didPressedLoadNews() {
    // 3007: 隱私政策
    // 3008: 用戶協議
    api.loadNews(newsId: '3008').then((item) {
      if (item == null) return;
      print(item.n_content);
    });
  }

  // 接口測試: deviceLogin
  // void didPressedAPIdeviceLogin() async {
  //   await doDeviceLogin().then((item) {
  //     if (item == null) return;

  //     print(item.session);
  //     print(item.uid);
  //     session = item.session;
  //     uid = item.uid;
  //   });
  // }

  // // 接口測試: checkUpdateV2
  // void didPressedLatestVersion() async {
  //   await getLatestVersion().then((item) {
  //     if (item == null) return;

  //     print(item.minimumVersion);
  //     print(item.en.updateContent.first.imageUrl);
  //   });
  // }

  // // 接口測試: Logout
  // void didPressedAPILogout() async {
  //   await doLogout().then((item) {
  //     // if (item == null) return;

  //     // print(item.minimumVersion);
  //     // print(item.en.updateContent.first.imageUrl);
  //   });
  // }

  // 檢查系統語言
  void checkLocalLanguage() {
    var localName = Platform.localeName;
    print(Platform.localeName);

    if (localName.startsWith('zh_')) {
      localName = 'CN';
    } else {
      localName = 'EN';
    }
    print(localName);
  }

  void showLoading() async {
    SmartDialog.showLoading();
    Timer.periodic(Duration(seconds: 3), (timer) {
      timer.cancel();
      SmartDialog.dismiss();
    });
  }

  //
  void loadAnnouncement() async {
    // api.loadAnnouncement();
    // api.loadActivityInfo();

    // var items = await api.loadHomeChannelList();
    // for (var item in items) {
    //   print(item.column_type_id);
    // }
    // print(items.length);
    // api.loadMoreLike();
    // await api.loadHomeMediaList(103);
    await api.loadShortMedias();
  }
}
