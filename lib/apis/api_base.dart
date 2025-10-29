import 'dart:io';

import 'package:dashflix/models/basic_model.dart';
import 'package:dashflix/root/welcome_page.dart';
import 'package:dashflix/root/welcome_provider.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:get/get_core/get_core.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:dashflix/utils/utils.dart';
import 'package:dashflix/config.dart';
import 'package:logger/logger.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';

// 接口使用的常數
String API_DEVICE_ID = '';
String API_DEVICE_MODEL = '';
String API_UID = '';
String API_SESSION = '';
String LOCAL_LANGUAGE = '';

// 獲取:
Future<BasicModel> post(
  String url, {
  Map<String, dynamic>? body,
  dynamic model,
  bool isMap = true,
  bool displayToast = false,
}) async {
  return await apiPost(url, body: body, displayToast: displayToast).then((
    value,
  ) {
    // 不需轉換為 model
    if (value == null) return BasicModel();
    if (model == null) return BasicModel.fromJson(value);

    // 需要轉換為 model
    try {
      return BasicModel.fromJson(value, model: model, isMap: isMap);
    } catch (e) {
      Logger().e(e.toString());
      return BasicModel();
    }
  });
}

// 獲取:
// Future<BasicModel> postList(
//   String url, {
//   Map<String, dynamic>? body,
//   dynamic model,
//   bool isMap = true,
// }) async {
//   return await apiPost(url, body: body).then((value) {
//     // 不需轉換為 model
//     if (model == null) return value;

//     // 需要轉換為 model
//     try {
//       var item = BasicModel.fromJson(value, model: model, isMap: isMap);

//       return item.code == 200 ? item : BasicModel();
//     } catch (e) {
//       Logger().e(e.toString());
//       return BasicModel();
//     }
//   });
// }

// POST 請求
// 所有請求的 body 都會自動填充 uid 和 session
Future<dynamic> apiPost(
  String path, {
  Map<String, dynamic>? body,
  bool isPrintResponseBody = true,
  bool isPrintError = true,
  bool displayToast = false,
}) async {
  var log = Logger();
  var domain = IS_DEVELOP_MODE ? URL_DOMAIN_UAT : URL_DOMAIN_ONLINE;
  String url = '$domain/$URL_APP_ID/$URL_CHANNEL_ID$path';

  //
  body ??= {};
  body = await fillBasicInfo(body); // 填充基礎訊息
  body = localSign(body); // 本地簽名

  //
  Map<String, String> headers = {
    'Content-Type': 'application/json',
    'version': packageInfo.version,
    'Language': getLocalLanguage(),
    'X-Request-Id': Uuid().v4().replaceAll('-', ''),
    'X-Request-Nonce': Uuid().v4().replaceAll('-', ''),
    'X-Request-Timestamp': body['timestamp'].toString(),
  };

  //
  var logText = '';
  logText += '[POST]\n';
  logText += url;

  logText += '\n\n======= REQUEST =======\n';
  logText += '[Headers]\n';
  logText += jsonEncode(headers);
  logText += '\n[Body]\n';
  logText += jsonEncode(body);

  //
  final response = await http.post(
    Uri.parse(url),
    headers: headers,
    body: jsonEncode(body),
  );

  //
  logText += '\n\n======= RESPONSE =======\n';
  logText += response.body;

  //
  if (response.statusCode == 503) {
    Fluttertoast.showToast(msg: '503: $path');
    return;
  }

  if (response.statusCode == 200) {
    try {
      final body = json.decode(response.body);
      var item = BasicModel.fromJson(body, needConvert: false);

      if (item.code == 200) {
        if (isPrintResponseBody) {
          log.i(logText);
        }
        return body;
      } else {
        // 401 表示 Session 超時(一個月)，需要重新登錄
        if (item.code == 401) {
          Get.offAll(
            ChangeNotifierProvider(
              create: (context) => WelcomeProvider(),
              child: WelcomePage(),
            ),
          );
          return;
        }

        //
        if (displayToast) {
          Fluttertoast.showToast(msg: item.msg);
        }

        log.e(logText);
        Fluttertoast.showToast(msg: item.msg);
        return null;
      }
    } catch (e) {
      logText += '\n\n';
      logText += e.toString();

      log.e(logText);
      return null;
    }
  } else {
    try {
      final body = json.decode(response.body);
      if (body["code"] == 401) {
        Get.offAll(WelcomePage());
        return;
      }
    } catch (e) {
      print(url);
      print(response.body);
      print(e.toString());
      return;
    }

    if (isPrintError) {
      Fluttertoast.showToast(msg: '通信失败');
    }
    logText += response.body.toString();
    log.e(logText);

    return null;
  }
}

// 填充基礎信息
Future<Map<String, dynamic>> fillBasicInfo(Map<String, dynamic> map) async {
  // 如果是初次調用，從設備獲取設備訊息；反之從緩存中獲取
  if (API_DEVICE_ID.isEmpty || API_DEVICE_MODEL.isEmpty) {
    var device = DeviceInfoPlugin();
    if (Platform.isIOS) {
      var info = await device.iosInfo;
      API_DEVICE_ID = info.data['identifierForVendor'];
      API_DEVICE_MODEL = info.data['name'];
    } else if (Platform.isAndroid) {
      var info = await device.androidInfo;
      API_DEVICE_ID = info.id;
      API_DEVICE_MODEL = info.model;
    } else {
      var info = await device.webBrowserInfo;
      API_DEVICE_ID = info.userAgent ?? '';
      API_DEVICE_MODEL = 'web';
    }
  }

  // 測試
  // API_DEVICE_ID = '34562576-4666-4481-AAB2-938234CFAFE9F8B';

  //
  map['ad_id'] = '0';
  map['deviceid'] = API_DEVICE_ID;
  map['deviceMark'] = API_DEVICE_ID;
  map['deviceMarkType'] = '1';
  map['isNew'] = '0';
  map['language'] = getLocalLanguage();
  map['model'] = API_DEVICE_MODEL;
  map['platform'] = Platform.isIOS
      ? 'ios'
      : Platform.isAndroid
      ? 'android'
      : 'web';
  map['session'] = API_SESSION;
  map['timestamp'] = (DateTime.now().millisecondsSinceEpoch / 1000).toInt();
  map['uid'] = API_UID;

  return map;
}

// 本地簽名
Map<String, dynamic> localSign(Map<String, dynamic> map) {
  // 正向排序 keys
  List<String> keys = map.keys.toList();
  keys.sort();

  // 首次加密
  var text = '';
  for (var key in keys) {
    if (map[key] is! String) {
      text += (map[key] ?? '').toString();
    } else {
      text += map[key] ?? '';
    }
  }
  var ciphertext = generateMd5(text);

  // 二次加密
  map['sign'] = generateMd5(URL_APP_ID + ciphertext + URL_APP_KEY);

  return map;
}
