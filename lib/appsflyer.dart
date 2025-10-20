import 'package:appsflyer_sdk/appsflyer_sdk.dart';

// 埋點
var appsFlyer = AppsFlyer();

class AppsFlyer {
  AppsflyerSdk? appsflyerSdk;

  void init() {
    AppsFlyerOptions appsFlyerOptions = AppsFlyerOptions(
      afDevKey: 'L3StM4KKHRT4cXTwdUCyzj',
      appId: '6478900104',
    );

    appsflyerSdk = AppsflyerSdk(appsFlyerOptions);
  }

  // 上報
  void postEvent(String name, Map values) {
    appsflyerSdk?.logEvent(name, values);
  }
}
