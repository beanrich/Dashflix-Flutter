import 'dart:async';
import 'dart:io';

import 'package:dashflix/config.dart';
import 'package:dashflix/apis/api_interface.dart';
import 'package:dashflix/models/news_model.dart';
import 'package:dashflix/root/home/search/search_page.dart';
// import 'package:dashflix/root/profile/account_setting_page.dart';
import 'package:dashflix/root/profile/delete_account_page.dart';
import 'package:dashflix/root/profile/feedback/feedback_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:logger/logger.dart';
import 'package:pay/pay.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';

import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:in_app_purchase_android/billing_client_wrappers.dart';
import 'package:in_app_purchase_android/in_app_purchase_android.dart';
import 'package:in_app_purchase_storekit/in_app_purchase_storekit.dart';
import 'package:in_app_purchase_storekit/store_kit_wrappers.dart';

class TestPage extends StatelessWidget {
  TestPage({super.key});

  String _kConsumableId = 'consumable';
  String _kUpgradeId = 'upgrade';
  String _kSilverSubscriptionId = 'subscription_silver';
  String _kGoldSubscriptionId = 'subscription_gold';
  List<String> _kProductIds = <String>[
    'dashflix_sub_weekly_pass',
    'dashflix_sub_monthly_pass',
    'dashflix_consumable_annual_pass',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('臨時性功能列表')),
      body: ListView(children: [initCell('aaa', aaa), initCell('bbb', bbb)]),
    );
  }

  //
  Widget initCell(String title, Function()? opTap) {
    return GestureDetector(
      onTap: opTap,
      child: Container(
        height: 52,
        alignment: Alignment.centerLeft,
        decoration: BoxDecoration(
          border: BoxBorder.all(color: Colors.grey, width: 1),
        ),
        padding: EdgeInsets.only(left: 8, right: 8),
        child: Text(title),
      ),
    );
  }

  void aaa() async {
    var defaultGooglePayConfig = PaymentConfiguration.fromJsonString("""{
  "apiVersion": 2,
  "apiVersionMinor": 0,
  "allowedPaymentMethods": [
    {
      "type": "CARD",
      "parameters": {
        "allowedAuthMethods": ["PAN_ONLY", "CRYPTOGRAM_3DS"],
        "allowedCardNetworks": ["AMEX", "DISCOVER", "INTERAC", "JCB", "MASTERCARD", "VISA"]
      }
    }
  ]
}""");

    var defaultApplePayConfig = PaymentConfiguration.fromJsonString("""{
  "apiVersion": 2,
  "apiVersionMinor": 0,
  "allowedPaymentMethods": [
    {
      "type": "CARD",
      "parameters": {
        "allowedAuthMethods": ["PAN_ONLY", "CRYPTOGRAM_3DS"],
        "allowedCardNetworks": ["AMEX", "DISCOVER", "INTERAC", "JCB", "MASTERCARD", "VISA"]
      }
    }
  ]
}""");
    return;
    final Pay _payClient = Pay({
      PayProvider.google_pay: defaultGooglePayConfig,
      PayProvider.apple_pay: defaultApplePayConfig,
    });

    var _paymentItems = [
      PaymentItem(
        label: 'Total',
        amount: '99.99',
        status: PaymentItemStatus.final_price,
      ),
    ];
    final result = await _payClient.showPaymentSelector(
      PayProvider.apple_pay,
      _paymentItems,
    );
  }

  //
  final InAppPurchase _inAppPurchase = InAppPurchase.instance;
  late StreamSubscription<List<PurchaseDetails>> _subscription;

  void bbb() async {
    print('ccc');
    await initStoreInfo();
    return;
    print('bbb');
    // _subscription.cancel();
    final Stream<List<PurchaseDetails>> purchaseUpdated =
        _inAppPurchase.purchaseStream;
    _subscription = purchaseUpdated.listen(
      (List<PurchaseDetails> purchaseDetailsList) {
        _listenToPurchaseUpdated(purchaseDetailsList);
      },
      onDone: () {
        print('done');
        _subscription.cancel();
      },
      onError: (Object error) {
        print('error');
        // handle error here.
      },
    );
    print('finished?');
    // print(_subscription.);
  }

  Future<void> _listenToPurchaseUpdated(
    List<PurchaseDetails> purchaseDetailsList,
  ) async {
    print('_listenToPurchaseUpdated');
    for (final PurchaseDetails purchaseDetails in purchaseDetailsList) {
      print(purchaseDetails.productID);
      // if (purchaseDetails.status == PurchaseStatus.pending) {
      //   showPendingUI();
      // } else {
      //   if (purchaseDetails.status == PurchaseStatus.error) {
      //     handleError(purchaseDetails.error!);
      //   } else if (purchaseDetails.status == PurchaseStatus.purchased ||
      //       purchaseDetails.status == PurchaseStatus.restored) {
      //     final bool valid = await _verifyPurchase(purchaseDetails);
      //     if (valid) {
      //       unawaited(deliverProduct(purchaseDetails));
      //     } else {
      //       _handleInvalidPurchase(purchaseDetails);
      //       return;
      //     }
      //   }
      //   if (Platform.isAndroid) {
      //     if (!_kAutoConsume && purchaseDetails.productID == _kConsumableId) {
      //       final InAppPurchaseAndroidPlatformAddition androidAddition =
      //           _inAppPurchase.getPlatformAddition<
      //               InAppPurchaseAndroidPlatformAddition>();
      //       await androidAddition.consumePurchase(purchaseDetails);
      //     }
      //   }
      //   if (purchaseDetails.pendingCompletePurchase) {
      //     await _inAppPurchase.completePurchase(purchaseDetails);
      //   }
      // }
    }
  }

  Future<void> initStoreInfo() async {
    final bool isAvailable = await _inAppPurchase.isAvailable();
    if (!isAvailable) {
      // setState(() {
      //   _isAvailable = isAvailable;
      //   _products = <ProductDetails>[];
      //   _purchases = <PurchaseDetails>[];
      //   _notFoundIds = <String>[];
      //   _consumables = <String>[];
      //   _purchasePending = false;
      //   _loading = false;
      // });
      print('不可用');
      return;
    }
    print('可用');

    if (Platform.isIOS) {
      final InAppPurchaseStoreKitPlatformAddition iosPlatformAddition =
          _inAppPurchase
              .getPlatformAddition<InAppPurchaseStoreKitPlatformAddition>();
      await iosPlatformAddition.setDelegate(ExamplePaymentQueueDelegate());
    }

    final ProductDetailsResponse productDetailResponse = await _inAppPurchase
        .queryProductDetails(_kProductIds.toSet());
    if (productDetailResponse.error != null) {
      print('productDetailResponse.error != null');
      // setState(() {
      //   _queryProductError = productDetailResponse.error!.message;
      //   _isAvailable = isAvailable;
      //   _products = productDetailResponse.productDetails;
      //   _purchases = <PurchaseDetails>[];
      //   _notFoundIds = productDetailResponse.notFoundIDs;
      //   _consumables = <String>[];
      //   _purchasePending = false;
      //   _loading = false;
      // });
      return;
    }

    if (productDetailResponse.productDetails.isEmpty) {
      print('productDetailResponse.productDetails.isEmpty');
      // setState(() {
      //   _queryProductError = null;
      //   _isAvailable = isAvailable;
      //   _products = productDetailResponse.productDetails;
      //   _purchases = <PurchaseDetails>[];
      //   _notFoundIds = productDetailResponse.notFoundIDs;
      //   _consumables = <String>[];
      //   _purchasePending = false;
      //   _loading = false;
      // });
      return;
    }

    // final List<String> consumables = await ConsumableStore.load();
    // setState(() {
    //   // _isAvailable = isAvailable;
    //   // _products = productDetailResponse.productDetails;
    //   // _notFoundIds = productDetailResponse.notFoundIDs;
    //   // _consumables = consumables;
    //   // _purchasePending = false;
    //   // _loading = false;
    // });

    print('正常?');
  }
}

/// Example implementation of the
/// [`SKPaymentQueueDelegate`](https://developer.apple.com/documentation/storekit/skpaymentqueuedelegate?language=objc).
///
/// The payment queue delegate can be implementated to provide information
/// needed to complete transactions.
class ExamplePaymentQueueDelegate implements SKPaymentQueueDelegateWrapper {
  @override
  bool shouldContinueTransaction(
    SKPaymentTransactionWrapper transaction,
    SKStorefrontWrapper storefront,
  ) {
    return true;
  }

  @override
  bool shouldShowPriceConsent() {
    return false;
  }
}
