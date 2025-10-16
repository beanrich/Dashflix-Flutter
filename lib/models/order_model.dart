class OrderModel {
  String orderId = '';
  String transOrderId = '';
  String amount = '';
  String currency = '';
  String payType = '';
  String status = '';
  String payUrl = '';
  OrderExtModel ext = OrderExtModel();

  OrderModel();
  OrderModel.fromJson(Map<String, dynamic> map) {
    orderId = map['orderId'] ?? '';
    transOrderId = map['transOrderId'] ?? '';
    amount = map['amount'] ?? '';
    currency = map['currency'] ?? '';
    payType = map['payType'] ?? '';
    status = map['status'] ?? '';
    payUrl = map['payUrl'] ?? '';

    print(map['ext']);
    ext = OrderExtModel.fromJson(map['ext'] ?? {});
  }
}

class OrderExtModel {
  String offer_identifier = '';
  String app_account_token = '';
  String signature = '';
  String key_identifier = '';
  String nonce = '';
  int timestamp = 0;

  OrderExtModel();
  OrderExtModel.fromJson(Map<String, dynamic> map) {
    offer_identifier = map['offer_identifier'] ?? '';
    app_account_token = map['app_account_token'] ?? '';
    signature = map['signature'] ?? '';
    key_identifier = map['key_identifier'] ?? '';
    nonce = map['nonce'] ?? '';
    timestamp = map['timestamp'] ?? 0;
  }
}
