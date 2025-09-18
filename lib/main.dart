import 'dart:io';

import 'package:dashflix/root/welcome_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/route_manager.dart';
import 'l10n/app_localizations.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    // return GetMaterialApp(
    //   localizationsDelegates: AppLocalizations.localizationsDelegates, // 跟隨系統語言
    //   supportedLocales: [
    //     Locale('en'), // English
    //     Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'), // 簡體中文
    //     Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'), // 繁體中文
    //   ],
    //   home: WelcomePage(),
    // );
    return AnnotatedRegion(
      value: SystemUiOverlayStyle(
        statusBarIconBrightness: Brightness.light, // 狀態列改為白色
      ),
      child: GetMaterialApp(
        localizationsDelegates:
            AppLocalizations.localizationsDelegates, // 跟隨系統語言
        supportedLocales: [
          Locale('en'), // English
          Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'), // 簡體中文
          Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'), // 繁體中文
        ],
        home: WelcomePage(),
      ),
    );
  }
}
