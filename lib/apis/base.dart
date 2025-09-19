import 'dart:io';

import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:dashflix/utils/utils.dart';
import 'package:dashflix/config.dart';
import 'package:logger/logger.dart';
import 'package:device_info_plus/device_info_plus.dart';

// 接口使用的常數
String API_DEVICE_ID = '';
String API_DEVICE_MODEL = '';
int API_UID = 0;
String API_SESSION = '';

// POST 請求
// 所有請求的 body 都會自動填充 uid 和 session
Future post(
  String path, {
  Map<String, String>? body,
  bool isPrintResponseBody = true,
  bool isPrintError = true,
}) async {
  var domain = IS_UAT_MODE ? URL_DOMAIN_UAT : URL_DOMAIN_ONLINE;
  String url = '$domain/$URL_APP_ID/$URL_CHANNEL_ID$path';

  //
  body ??= {};
  body = await fillBasicInfo(body); // 填充基礎訊息
  body = localSign(body); // 本地簽名

  Logger().i(url);
  Logger().i(body);

  //
  final response = await http.post(
    Uri.parse(url),
    headers: {'app-version': APP_VERSION},
    body: body,
  );

  //
  if (response.statusCode == 200) {
    try {
      final body = json.decode(response.body);

      if (isPrintResponseBody) Logger().i(body);

      return body;
    } catch (e) {
      Logger().e(url);
      throw (e.toString());
    }
  } else {
    if (isPrintError) {
      Fluttertoast.showToast(msg: '通信失败');
    }

    Logger().e(response.body);

    return null;
  }
}

// 填充基礎信息
Future<Map<String, String>> fillBasicInfo(Map<String, String> map) async {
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

  //
  // var log = Logger();
  // log.i(deviceID);
  // log.i(deviceModel);

  //
  map['ad_id'] = '0';
  map['deviceid'] = API_DEVICE_ID;
  map['deviceMark'] = API_DEVICE_ID;
  map['deviceMarkType'] = '1';
  map['isNew'] = '0';
  map['language'] = Platform.localeName;
  map['model'] = API_DEVICE_MODEL;
  map['platform'] = Platform.isIOS
      ? 'ios'
      : Platform.isAndroid
      ? 'android'
      : 'web';
  map['session'] = API_SESSION;
  map['timestamp'] = (DateTime.now().millisecondsSinceEpoch / 1000)
      .toInt()
      .toString();
  map['uid'] = API_UID.toString();

  return map;
}

// 本地簽名
Map<String, String> localSign(Map<String, String> map) {
  // 正向排序 keys
  List<String> keys = map.keys.toList();
  keys.sort();

  // 首次加密
  var text = '';
  for (var key in keys) {
    text += map[key] ?? '';
  }
  var ciphertext = generateMd5(text);

  // 二次加密
  map['sign'] = generateMd5(URL_APP_ID + ciphertext + URL_APP_KEY);

  return map;
}
