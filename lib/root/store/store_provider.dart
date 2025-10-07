import 'dart:async';

import 'package:dashflix/apis/api_interface.dart';
import 'package:dashflix/models/subscription_package_model.dart';
import 'package:dashflix/models/user_provider.dart';
import 'package:dashflix/root/store/store_info_dialog.dart';
import 'package:dashflix/root/store/subscription_success_dialog.dart';
import 'package:flutter/material.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:pay/pay.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class StoreProvider extends ChangeNotifier {
  final RefreshController refreshController = RefreshController();
  bool isShowBack = false; // 是否展示返回按鈕
  BuildContext? context;

  //
  final InAppPurchase _inAppPurchase = InAppPurchase.instance;
  late StreamSubscription<List<PurchaseDetails>> _subscription;

  // 可供訂閱的套餐列表
  List<SubscriptionPackageModel> items = [];

  //
  StoreProvider({bool showBack = false}) {
    isShowBack = showBack;
    loadData();
  }

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }

  // 設置 BuildContext
  void setBuildContext(BuildContext context) {
    if (this.context == null || this.context != context) {
      this.context = context;
      loadData();
    }
  }

  void ccc() async {
    // _subscription.cancel();
    final Stream<List<PurchaseDetails>> purchaseUpdated =
        _inAppPurchase.purchaseStream;
    _subscription = purchaseUpdated.listen(
      (List<PurchaseDetails> purchaseDetailsList) {
        _listenToPurchaseUpdated(purchaseDetailsList);
      },
      onDone: () {
        _subscription.cancel();
      },
      onError: (Object error) {
        // handle error here.
      },
    );
  }

  Future<void> _listenToPurchaseUpdated(
    List<PurchaseDetails> purchaseDetailsList,
  ) async {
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

  void loadData() async {
    if (context != null) {
      userReadProvider(context!).updateUserInformation();
    }

    items = await api.loadSubscriptionPackageList();
    notifyListeners();

    endRefresh();
  }

  // 下拉刷新
  void onRefresh() async {
    loadData();
  }

  // 結束刷新
  void endRefresh() {
    if (refreshController.isRefresh) refreshController.refreshCompleted();
    if (refreshController.isLoading) refreshController.loadComplete();
  }

  // 已切換到當前分頁
  void didSwitchToCurrentTab() {
    //
  }

  // 點擊: 導航列右側的信息按鈕
  void didPressedInfo(BuildContext context) async {
    //  InappPurchaseServ.getInstance().initListener(context);
    var f = await InAppPurchase.instance.isAvailable();
    print(f);
    Set<String> productIds = {
      'dashflix_sub_weekly_pass',
      'dashflix_sub_monthly_pass',
      'dashflix_consumable_annual_pass',
    };

    var ee = await InAppPurchase.instance.queryProductDetails(productIds);
    print(ee);
    print(ee.productDetails.length);

    if (ee.error != null) {
      print(ee.error.toString());
      return;
    }

    for (var d in ee.productDetails) {
      print(d.id);
      print(d.price);
    }

    return;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return StoreInfoDialog();
      },
    );
  }

  // 點擊: 套餐按鈕
  void didPressedPackage(SubscriptionPackageModel item) async {
    print('didPressedPackage ${item.title}');

    // await api.loadOrderNo(item.gearId);
    // return;
  }

  // const _paymentItems = [
  //   PaymentItem(
  //     label: 'Total',
  //     amount: '99.99',
  //     status: PaymentItemStatus.final_price,
  //   ),
  // ];

  // Widget cc() async{
  //   return Container();

  // //   final result = await _payClient.showPaymentSelector(
  // //   PayProvider.apple_pay,
  // //   _paymentItems,
  // // );

  //   // PaymentConfiguration.fromJsonString(defaultapp)
  //   // return ApplePayButton(
  //   //   paymentConfiguration: PaymentConfiguration.fromJsonString(
  //   //     defaultApplePayConfigStri,
  //   //   ),
  //   //   paymentItems: _paymentItems,
  //   //   style: ApplePayButtonStyle.black,
  //   //   type: ApplePayButtonType.buy,
  //   //   margin: const EdgeInsets.only(top: 15.0),
  //   //   onPaymentResult: onApplePayResult,
  //   //   loadingIndicator: const Center(child: CircularProgressIndicator()),
  //   // );
  // }

  // void onApplePayResult(paymentResult) {
  //   // Send the resulting Apple Pay token to your server / PSP
  // }

  // void onGooglePayResult(paymentResult) {
  //   // Send the resulting Google Pay token to your server / PSP
  // }

  // 訂閱成功 => 顯示訂閱成功彈窗
  void didSubscriptionSuccessful(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return SubscriptionSuccessDialog(packageName: '套餐名', dueDate: '截止日');
      },
    );
  }
}
