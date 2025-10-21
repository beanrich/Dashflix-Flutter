import 'dart:async';
import 'dart:io';

import 'package:dashflix/apis/api_base.dart';
import 'package:dashflix/apis/api_interface.dart';
import 'package:dashflix/config.dart';
import 'package:dashflix/models/order_model.dart';
import 'package:dashflix/models/subscription_package_model.dart';
import 'package:dashflix/models/user_provider.dart';
import 'package:dashflix/root/store/store_info_dialog.dart';
import 'package:dashflix/root/store/subscription_success_dialog.dart';
import 'package:dashflix/utils/service.dart';
import 'package:dashflix/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:provider/provider.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:in_app_purchase_android/in_app_purchase_android.dart';
import 'package:in_app_purchase_storekit/in_app_purchase_storekit.dart';
import 'package:in_app_purchase_storekit/store_kit_wrappers.dart';
import 'package:uuid/uuid.dart';

class StoreProvider extends ChangeNotifier {
  // 外部控制
  bool isShowBack = false; // 是否展示返回按鈕

  //
  final RefreshController refreshController = RefreshController();
  BuildContext? context;

  //
  late InAppPurchase inAppPurchase;
  late StreamSubscription<List<PurchaseDetails>> _subscription;

  // 可供訂閱的套餐列表
  List<SubscriptionPackageModel> items = [];

  // 蘋果/谷歌平台上設定的套餐
  List<ProductDetails> productItems = [];
  // String productID = ''; // 待支付的商品 ID
  // String orderNo = ''; // 待支付的商品 ID

  // 支付相關
  SubscriptionPackageModel? digiplusItem; // 紀錄: 即將支付的套餐
  ProductDetails? platformItem; // 紀錄: 套餐所對應到 Apple/Google 平台的商品
  OrderModel? orderItem; // 紀錄: 即將支付的訂單訊息

  // 商品 ID
  Set<String> productIds2 = {
    // Apple
    'com.dash.subannual1999',
    'com.dash.submonthly299',
    'com.dash.subweekly99',
    // 'com.dash.subannual1999', // Annual Pass
    // 'com.dash.submonthly299', // Monthly Pass
    // 'com.dash.subweekly99', // Weekly Pass
    // 'com.dash.uat.subweekly99',
    // 'com.dash.uat.submonthly199',
    // 'com.dash.uat.subannual1999',
    // '100000112',
    // '100000113',
    // '100000114',
    'com.dash.uat.100',
    'com.test.uat.dash1000',
    'com.test.uat.dash10000',
    'com.test.uat.dash200',
    'com.dash.uat.300',
    'com.test.uat.dash3000',
    'com.test.uat.dash50',
    'com.test.uat.dash500',
    'com.test.uat.dash5000',
    'com.test.uat.dash1200',
    'com.dash.uat.first200',

    // 'com.dash.uat.100',
    'com.dash.uat.200',

    // Android
    'com.dash.subannual1999.99',
    'com.dash.submonthly299.99',
    'com.dash.subweekly99.99',
    'com.dash.sub',
    'com.dash.100',
    'com.dash.300',
    'annual1999-99',
  };

  // 已切換到當前分頁
  void didSwitchToCurrentTab() {
    //
  }

  //
  StoreProvider({bool showBack = false}) {
    isShowBack = showBack;

    // 初始化: In-App Purchase
    initInAppPurchase();

    //
    loadData();
  }

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }

  // 初始化: In-App-Purchase
  void initInAppPurchase() async {
    //
    inAppPurchase = InAppPurchase.instance;
    _subscription = inAppPurchase.purchaseStream.listen(
      (purchaseDetailsList) {
        print('[訂閱的] 收到 initInAppPurchase 回調');
        listenToPurchaseUpdated(purchaseDetailsList);
      },
      onDone: () {
        print('[訂閱的] onDonw');
        _subscription.cancel();
      },
      onError: (error) {
        print('[訂閱的] onError');
        // Handle any errors from the purchase stream
        print('Error in purchase stream: $error');
      },
    );
  }

  // 設置 BuildContext
  void setBuildContext(BuildContext context) {
    if (this.context == null || this.context != context) {
      this.context = context;
      loadData();
    }
  }

  // 監聽: 支付成功回調
  Future listenToPurchaseUpdated(
    List<PurchaseDetails> purchaseDetailsList,
  ) async {
    for (final PurchaseDetails purchaseDetails in purchaseDetailsList) {
      if (purchaseDetails.status == PurchaseStatus.canceled) {
        // User canceled the purchase
        print('Purchase canceled by user: ${purchaseDetails.productID}');
      } else if (purchaseDetails.status == PurchaseStatus.purchased) {
        // Purchase successful
        print('Purchase successful: ${purchaseDetails.productID}');
        // Handle successful purchase, e.g., deliver content, verify.
      } else if (purchaseDetails.status == PurchaseStatus.error) {
        // An error occurred during the purchase
        print('Purchase error: ${purchaseDetails.error?.message}');
        // print(purchaseDetails.error?.code);

        // 主動詢問後台，是否訂閱成功
        if (Platform.isAndroid) {
          refreshUserOwnedPlans();
        }
      } else if (purchaseDetails.status == PurchaseStatus.restored) {
        print('purchaseDetails.status == PurchaseStatus.restored');

        // print(purchaseDetails.productID);
        // print(purchaseDetails.purchaseID);
        // print(purchaseDetails.transactionDate);
        // print(purchaseDetails.error);
        // print(purchaseDetails.verificationData);
        // print(purchaseDetails.pendingCompletePurchase);

        // 交易時間
        DateTime transactionDate = DateTime.parse(
          purchaseDetails.transactionDate ?? '',
        );

        var diff = DateTime.now().difference(transactionDate);

        // 當支付時間與當前時間超過十秒判斷為已購買過
        if (diff.inSeconds > 10) {
          Fluttertoast.showToast(msg: '已购买');
          return;
        }

        // 顯示: 訂閱成功彈窗
        refreshUserOwnedPlans();
      } else {
        print('其他 ${purchaseDetails.status.toString()}');
        print('其他 ${purchaseDetails.status.toString()}');
      }
    }
  }

  // 刷新: 用戶訂閱訊息
  void refreshUserOwnedPlans() async {
    UserProvider userProvider = userReadProvider(context!);

    // 訂閱前的到期時間
    var currentExpireTime = userProvider.user_svip_expire_time * 1000;

    // 購買/訂閱成功
    // 更新用戶最新訂閱日期
    SmartDialog.showLoading();
    await userProvider.updateUserInformation();
    SmartDialog.dismiss();

    // 訂閱後的到期時間
    var newExpireTime = userProvider.user_svip_expire_time * 1000;

    // 防呆: 僅在時間有變化時才顯示彈窗
    if (newExpireTime <= currentExpireTime) return;

    //
    var dueDate = DateTime.fromMillisecondsSinceEpoch(newExpireTime);
    var dueDateText = '${dueDate.day}/${dueDate.month}, ${dueDate.year}';
    var item = digiplusItem ?? SubscriptionPackageModel();

    // 顯示訂閱成功彈窗
    didSubscriptionSuccessful(item.title, dueDateText);
  }

  Future loadData() async {
    if (context != null) {
      userReadProvider(context!).updateUserInformation();
    }

    //
    SmartDialog.showLoading();
    items = await api.loadSubscriptionPackageList();
    notifyListeners();

    //
    await loadProducts();
    SmartDialog.dismiss();

    endRefresh();
  }

  // 獲取: 支付產品列表
  // 0. BILLING_RESPONSE_RESULT_OK: Success
  // 1. BILLING_RESPONSE_RESULT_USER_CANCELED: User pressed back or canceled a dialog
  // 2. BILLING_RESPONSE_RESULT_SERVICE_UNAVAILABLE: Network connection is down
  // 3. BILLING_RESPONSE_RESULT_BILLING_UNAVAILABLE: Billing API version is not supported for the type requested
  // 4. BILLING_RESPONSE_RESULT_ITEM_UNAVAILABLE: Requested product is not available for purchase
  // 5. BILLING_RESPONSE_RESULT_DEVELOPER_ERROR: Invalid arguments provided to the API. This error can also indicate that the application was not correctly signed or properly set up for In-app Billing in Google Play, or does not have the necessary permissions in its manifest
  // 6. BILLING_RESPONSE_RESULT_ERROR: Fatal error during the API action
  // 7. BILLING_RESPONSE_RESULT_ITEM_ALREADY_OWNED: Failure to purchase since item is already owned
  // 8. BILLING_RESPONSE_RESULT_ITEM_NOT_OWNED: Failure to consume since item is not owned
  Future loadProducts() async {
    // 當前設備不支持購買
    if (await inAppPurchase.isAvailable() != true) {
      Fluttertoast.showToast(msg: local(context).store_tip7);
      return;
    }

    //
    if (Platform.isIOS) {
      final InAppPurchaseStoreKitPlatformAddition iosPlatformAddition =
          inAppPurchase
              .getPlatformAddition<InAppPurchaseStoreKitPlatformAddition>();
      await iosPlatformAddition.setDelegate(ExamplePaymentQueueDelegate());
    }

    //
    List<String> ids = [];
    for (var item in this.items) {
      String id = Platform.isIOS ? item.appleId : item.googleId;
      if (id.isNotEmpty) {
        ids.add(id);
      }
    }

    // 查詢平台上配置的商品訊息
    var items = await inAppPurchase.queryProductDetails(Set.from(ids));

    //
    if (items.error != null) {
      productItems = [];
      return;
    }

    productItems = items.productDetails;
  }

  // 下拉刷新
  void onRefresh() async {
    await loadData();
    endRefresh();
  }

  // 結束刷新
  void endRefresh() {
    if (refreshController.isRefresh) refreshController.refreshCompleted();
    if (refreshController.isLoading) refreshController.loadComplete();
  }

  // 點擊: 導航列右側的信息按鈕
  void didPressedInfo(BuildContext context) async {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => StoreInfoDialog(),
    );
  }

  // 點擊: 套餐按鈕
  void didPressedPackage(SubscriptionPackageModel item) async {
    // 當前設備不支持購買
    if (await inAppPurchase.isAvailable() != true) {
      Fluttertoast.showToast(msg: local(context).store_tip7);
      return;
    }

    // 查找對應產品
    String productId = Platform.isIOS ? item.appleId : item.googleId;
    ProductDetails? product;
    for (var loop in productItems) {
      if (loop.id == productId) {
        product = loop;
        break;
      }
    }

    // 防呆: 該商品不存在於 Apple/Google 後台
    if (product == null) {
      Fluttertoast.showToast(msg: local(context).store_tip8);
      return;
    }

    // 查詢訂單號
    SmartDialog.showLoading();
    OrderModel order = await api.loadOrderNo(item.gearId);
    SmartDialog.dismiss();

    // 紀錄
    // 1. 即將支付的套餐
    // 2. 套餐所對應到 Apple/Google 平台的商品
    // 3. 即將支付的訂單訊息
    digiplusItem = item;
    orderItem = order;
    platformItem = product;

    // 拉起支付彈窗
    doPayment(product, order);
  }

  // 拉起支付彈窗
  // Sandbox 測試帳號
  // https://temp-mail.org/
  // iOS: vesado9247@aiwanlab.com / 0be8939C
  // iOS: wiyafif433@bllibl.com   / 0be8939C
  // iOS: xohow61479@aiwanlab.com / 0be8939C
  // iOS: gonode3962@arqsis.com   / 0be8939C
  // iOS: gowejag998@arqsis.com   / 0be8939C
  // iOS: poxax84729@arqsis.com   / 0be8939C
  // Android: rommel9630
  // Android:
  // 登錄 https://play.google.com/console/
  // 選擇 App Dashflix 或 DashflixUAT
  // 在左側選擇 Test and release -> Testing -> Internal testing -> Join on the web -> Copy link
  //
  void doPayment(ProductDetails item, OrderModel order) async {
    // 當前設備不支持購買
    if (await inAppPurchase.isAvailable() != true) {
      Fluttertoast.showToast(msg: local(context).store_tip7);
      return;
    }

    // 設置商品
    PurchaseParam purchaseParam = Platform.isIOS
        ? PurchaseParam(
            productDetails: item,
            applicationUserName: order.ext.app_account_token,
          )
        : GooglePlayPurchaseParam(
            productDetails: item,
            applicationUserName: '$API_UID,$URL_CHANNEL_ID,${order.orderId}',
          );

    // 拉起原生支付彈窗
    // await inAppPurchase.buyConsumable(purchaseParam: purchaseParam);
  }

  // 訂閱成功 => 顯示訂閱成功彈窗
  void didSubscriptionSuccessful(String packageName, String dueDate) {
    showDialog(
      context: globalContext,
      barrierDismissible: false,
      builder: (context) {
        return SubscriptionSuccessDialog(
          packageName: packageName,
          dueDate: dueDate,
        );
      },
    );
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
