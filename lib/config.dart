//
import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';

bool IS_DEVELOP_MODE = true; // 是否為 UAT 環境

// 配置相關
// 開發中測試用
// String URL_DOMAIN_UAT = 'https://uatapi.d43c4a2.com/apis';
// String URL_DOMAIN_UAT = 'https://c66-dashflix-api.dgfat.com/apis'; // UAT 環境
// String URL_DOMAIN_UAT =
//     'https://c66-dashflix-api-ext.uatextback66.com/apis'; // UAT 環境
// String URL_DOMAIN_UAT = 'http://10.28.3.196:8080/apis'; // Lewis 環境

// 穩定環境
String URL_DOMAIN_UAT = 'https://api2.spicychiliti.com/apis'; // 舊項目開發環境
// String URL_DOMAIN_UAT = 'https://api.going-mars.com/apis'; // 舊項目線上環境
String URL_DOMAIN_ONLINE = 'https://api.going-mars.com/apis'; // 線上環境

// H5
// String URL_APP_ID = '8003';
// String URL_CHANNEL_ID = '600001';
// String URL_APP_KEY = '8b786248bc052a16267beb04686ebb15';

// App
String URL_APP_ID = '8000';
String URL_CHANNEL_ID = '500007';
String URL_APP_KEY = '0678635d4988dd4bdb05b885d5b9a034';

//
GlobalKey APP_GLOBAL_KEY = GlobalKey();

//
late PackageInfo packageInfo;

// 谷歌登錄
String SERVER_CLIENT_ID =
    '174879674929-ou836ghcj42d581kdegd4qvds436b227.apps.googleusercontent.com';
