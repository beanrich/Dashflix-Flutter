import 'package:dashflix/config.dart';
import 'package:dashflix/manager/news_manager.dart';
import 'package:dashflix/models/user_provider.dart';
import 'package:dashflix/root/home/home_provider.dart';
import 'package:dashflix/root/profile/profile_provider.dart';
import 'package:dashflix/root/reward/reward_provider.dart';
import 'package:dashflix/root/root_provider.dart';
import 'package:dashflix/root/short/media_provider.dart';
import 'package:dashflix/root/store/store_provider.dart';
import 'package:dashflix/root/welcome_page.dart';
import 'package:dashflix/utils/digiplus_widgets/digiplus_loading.dart';
import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/route_manager.dart';
import 'package:provider/provider.dart';
import 'l10n/app_localizations.dart';
import 'package:dashflix/root/welcome_provider.dart';
import 'firebase_options.dart';

void main() async {
  // 調試檢查無效值類型
  Provider.debugCheckInvalidValueType = null;

  // 當 main 函數中有 await 時，需要先調用此方法否則會有警告
  WidgetsFlutterBinding.ensureInitialized();

  // 集成firebase
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    // 設置 Status Bar 風格
    // SystemChrome.setSystemUIOverlayStyle(
    //   const SystemUiOverlayStyle(
    //     statusBarColor: Colors.deepOrange,
    //     statusBarIconBrightness: Brightness.light,
    //     statusBarBrightness: Brightness.light,
    //   ),
    // );

    //
    globalContext ??= globalContext;

    //
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => UserProvider()),
        ChangeNotifierProvider(create: (context) => WelcomeProvider()),
        ChangeNotifierProvider(create: (context) => RootProvider()),
        ChangeNotifierProvider(create: (context) => HomeProvider()),
        ChangeNotifierProvider(create: (context) => ShortProvider()),
        ChangeNotifierProvider(create: (context) => RewardProvider()),
        ChangeNotifierProvider(create: (context) => StoreProvider()),
        ChangeNotifierProvider(create: (context) => ProfileProvider()),
      ],
      child: GetMaterialApp(
        debugShowCheckedModeBanner: IS_DEVELOP_MODE,
        navigatorObservers: [FlutterSmartDialog.observer],
        builder: FlutterSmartDialog.init(
          loadingBuilder: (String msg) => initLoadingDialog(msg),
        ),
        theme: ThemeData(
          highlightColor: Colors.transparent,
          splashColor: Colors.transparent,
        ),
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

  // 初始化: 加載中彈窗樣式
  Widget initLoadingDialog(String msg) {
    return Center(
      child: Container(
        padding: EdgeInsets.all(30),
        decoration: BoxDecoration(
          color: Colors.black.withAlpha(128),
          borderRadius: BorderRadius.circular(15),
        ),
        child: DigiplusLoading(),
      ),
    );
  }
}
