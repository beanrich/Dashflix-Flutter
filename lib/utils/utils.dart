import 'package:dashflix/l10n/app_localizations.dart';
import 'package:crypto/crypto.dart';
import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

// 本地化字符串
AppLocalizations local(context) {
  return AppLocalizations.of(context)!;
}

// 對 String 進行 MD5 加密
String generateMd5(String input) {
  return md5.convert(utf8.encode(input)).toString();
}
