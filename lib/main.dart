import 'package:dashflix/config.dart';
import 'package:dashflix/models/user_provider.dart';
import 'package:dashflix/root/home/home_provider.dart';
import 'package:dashflix/root/profile/profile_provider.dart';
import 'package:dashflix/root/root_provider.dart';
import 'package:dashflix/root/short/short_provider.dart';
import 'package:dashflix/root/store/store_provider.dart';
import 'package:dashflix/root/welcome_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/route_manager.dart';
import 'package:provider/provider.dart';
import 'l10n/app_localizations.dart';
import 'package:dashflix/root/welcome_provider.dart';

void main() async {
  // main函数中有await时，需要先调用此方法否则会有警告
  // WidgetsFlutterBinding.ensureInitialized();

  // // 集成firebase
  // await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  Provider.debugCheckInvalidValueType = null;

  // EasyLoading.init();
  //
  // HttpOverrides.global = DevHttpOverrides();

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    // userReadProvider(context).loadUserInformation();

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => UserProvider()),
        ChangeNotifierProvider(create: (context) => WelcomeProvider()),
        ChangeNotifierProvider(create: (context) => RootProvider()),
        ChangeNotifierProvider(create: (context) => HomeProvider()),
        ChangeNotifierProvider(create: (context) => ShortProvider()),
        ChangeNotifierProvider(create: (context) => StoreProvider()),
        ChangeNotifierProvider(create: (context) => ProfileProvider()),
      ],
      child: GetMaterialApp(
        navigatorObservers: [FlutterSmartDialog.observer],
        builder: FlutterSmartDialog.init(),
        debugShowCheckedModeBanner: IS_UAT_MODE,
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

// class DevHttpOverrides extends HttpOverrides {
//   @override
//   HttpClient createHttpClient(final SecurityContext? context) {
//     return super.createHttpClient(context)
//       ..badCertificateCallback =
//           (X509Certificate cert, String host, int port) => true;
//   }
// }
