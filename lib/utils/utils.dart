import 'dart:io';

import 'package:dashflix/l10n/app_localizations.dart';
import 'package:crypto/crypto.dart';
import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

// 本地化字符串
AppLocalizations local(context) {
  return AppLocalizations.of(context)!;
}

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
