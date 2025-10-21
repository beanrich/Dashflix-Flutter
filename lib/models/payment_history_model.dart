import 'dart:ffi';

import 'package:fixnum/fixnum.dart';

class PaymentHistoryModel {
  String recordId = '';
  String title = '';
  int coinAmount = 0;
  int originalAmount = 0;
  int currencyAmount = 0;
  int status = 0;
  int payType = 0;
  String transOrderId = '';
  String createTime = '';

  PaymentHistoryModel();
  PaymentHistoryModel.fromJson(Map<String, dynamic> map) {
    recordId = map['recordId'] ?? '';
    title = map['title'] ?? '';
    coinAmount = map['coinAmount'] ?? 0;
    originalAmount = map['originalAmount'] ?? 0;
    currencyAmount = map['currencyAmount'] ?? 0;
    status = map['status'] ?? 0;
    payType = map['payType'] ?? 0;
    transOrderId = map['transOrderId'] ?? '';
    createTime = map['createTime'] ?? '';
  }
}
