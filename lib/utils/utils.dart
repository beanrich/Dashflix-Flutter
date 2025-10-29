import 'dart:io';

import 'package:dashflix/l10n/app_localizations.dart';
import 'package:crypto/crypto.dart';
import 'package:dashflix/root/home/home_provider.dart';
import 'package:dashflix/root/profile/profile_provider.dart';
import 'package:dashflix/root/reward/reward_provider.dart';
import 'package:dashflix/root/root_page.dart';
import 'package:dashflix/root/root_provider.dart';
import 'package:dashflix/root/short/media_provider.dart';
import 'package:dashflix/root/store/store_provider.dart';
import 'package:get/get.dart';
import 'dart:convert';

import 'package:get/get_core/get_core.dart';
import 'package:provider/provider.dart';

// 本地化字符串
AppLocalizations local(context) {
  return AppLocalizations.of(context)!;
}

// 本地語言
bool get isEN => getLocalLanguage() == 'EN'; // 英文
bool get isSC => getLocalLanguage() == 'CN'; // 簡體中文
bool get isTC => getLocalLanguage() == 'CT'; // 繁體中文

// 獲取: 本地語言
String getLocalLanguage() {
  var localName = Platform.localeName;

  // 目前中文皆判定為簡體中文
  return localName.startsWith('zh_') ? 'CN' : 'EN';
}

// 對 String 進行 MD5 加密
String generateMd5(String input) {
  return md5.convert(utf8.encode(input)).toString();
}

// 返回主頁
void toRootPage() {
  Get.offAll(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => RootProvider()),
        ChangeNotifierProvider(create: (_) => HomeProvider()),
        ChangeNotifierProvider(create: (_) => MediaProvider()),
        ChangeNotifierProvider(create: (_) => RewardProvider()),
        ChangeNotifierProvider(create: (_) => StoreProvider()),
        ChangeNotifierProvider(create: (_) => ProfileProvider()),
      ],
      child: RootPage(),
    ),
  );
}
