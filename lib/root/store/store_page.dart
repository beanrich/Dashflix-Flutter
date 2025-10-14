import 'dart:io';

import 'package:dashflix/models/subscription_package_model.dart';
import 'package:dashflix/models/user_provider.dart';
import 'package:dashflix/root/profile/background_top_image.dart';
import 'package:dashflix/root/store/store_provider.dart';
import 'package:dashflix/utils/colors.dart';
import 'package:dashflix/utils/digiplus_widgets/digiplus_refresh_header.dart';
import 'package:dashflix/utils/extension/double.dart';
import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/extension/text.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:dashflix/utils/widgets/size_32_button.dart';
import 'package:dashflix/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:provider/provider.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class StorePage extends StatelessWidget {
  const StorePage({super.key});

  @override
  Widget build(BuildContext context) {
    StoreProvider readProvider = context.read<StoreProvider>();
    StoreProvider watchProvider = context.watch<StoreProvider>();

    readProvider.setBuildContext(context);

    return Scaffold(
      backgroundColor: COLOR_PRIMARY,
      body: Stack(
        children: [
          BackgroundTopImage(),

          // 導航列
          Positioned(
            top: MediaQuery.of(context).padding.top,
            left: 0,
            right: 12,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // 左上: 返回按鈕
                context.watch<StoreProvider>().isShowBack
                    ? Container(
                        padding: EdgeInsets.only(left: 12),
                        child: Size32Button(
                          assets: 'assets/images/utils/icon_left_arrow_24.png',
                          onTap: () {
                            Get.back();
                          },
                        ),
                      )
                    : Container(),

                // 右上: 資訊按鈕
                SizedBox(
                  height: 48,
                  child: Size32Button(
                    assets: 'assets/images/utils/icon_info_24.png',
                    onTap: () => readProvider.didPressedInfo(context),
                  ),
                ),
              ],
            ),
          ),

          // 列表數據
          Positioned(
            top: MediaQuery.of(context).padding.top + 48,
            left: 0,
            right: 0,
            bottom: 0,
            child: SmartRefresher(
              controller: readProvider.refreshController,
              onRefresh: () => readProvider.onRefresh(),
              header: DigiplusRefreshHeader(),
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  // 我的訂閱
                  if (context.watch<UserProvider>().is_subscription == 1)
                    initMineSubscribeCell(context),

                  Text(
                    local(context).store_tip1,
                    style: inter400_18,
                    textAlign: TextAlign.center,
                  ),
                  17.heightSpace(),

                  GradientText(
                    local(context).store_tip2,
                    style: interStyle(w900, 24),
                    gradient: LinearGradient(
                      colors: [
                        Color(0xFFA800FF),
                        Color(0xFF4464C4),
                        Color(0xFF0BE1AF),
                      ],
                      begin: AlignmentGeometry.topLeft,
                      end: AlignmentGeometry.bottomRight,
                    ),
                    textAlign: TextAlign.center,
                  ),

                  12.heightSpace(),
                  Text(
                    local(context).store_tip3,
                    style: inter400_10_50,
                    textAlign: TextAlign.center,
                  ),
                  33.heightSpace(),

                  // 套餐列表
                  initPackagesView(readProvider),

                  // 臨時
                  // 16.heightSpace(),
                  // Container(
                  //   padding: EdgeInsets.symmetric(horizontal: 18),
                  //   child: GestureDetector(
                  //     onTap: () {
                  //       context.read<StoreProvider>().didSubscriptionSuccessful(
                  //         '套餐名',
                  //         '截止日',
                  //       );
                  //     },
                  //     child: Container(
                  //       height: 44,
                  //       color: Colors.green,
                  //       alignment: Alignment.center,
                  //       child: Text('臨時: 訂閱成功彈窗'),
                  //     ),
                  //   ),
                  // ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 我的訂閱
  Widget initMineSubscribeCell(BuildContext context) {
    UserProvider userProvider = userReadProvider(context);

    // 防呆: 非訂閱中或普通用戶
    if (userProvider.is_subscription == 1 || userProvider.user_type <= 0) {
      return Container();
    }

    // 特權類型 和 背景圖片
    String title = '';
    String image = '';
    switch (userProvider.user_type) {
      case 2:
        title = local(context).weekly_pass;
        image = 'assets/images/store/background_blue.png';
      case 3:
        title = local(context).annual_pass;
        image = 'assets/images/store/background_purple.png';
      case 4:
        title = local(context).monthly_pass;
        image = 'assets/images/store/background_yellow.png';
      case 5:
        title = local(context).one_day_pass;
        image = 'assets/images/store/background_blue.png';
      default:
        title = local(context).dashflix_pass;
        image = 'assets/images/store/background_blue.png';
    }

    // 續約日期
    var date = DateTime.fromMillisecondsSinceEpoch(
      userProvider.user_svip_expire_time,
    );
    var dateText = '${date.day}/${date.month}, ${date.year}';

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(local(context).my_plan, style: inter600_18),
          12.heightSpace(),
          Container(
            height: 72,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
            clipBehavior: Clip.hardEdge,
            child: Stack(
              children: [
                Positioned.fill(child: Image.asset(image, fit: BoxFit.fill)),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 22),
                  alignment: Alignment.center,
                  child: Row(
                    children: [
                      20.widthSpace(),
                      Image.asset('assets/images/store/icon_bonus.png'),
                      16.widthSpace(),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            local(context).monthly_pass,
                            style: interStyle(
                              w700,
                              18,
                              color: Color(0xFF19008F),
                            ),
                          ),
                          8.heightSpace(),
                          Text(
                            '${local(context).renewal_data_at}: $dateText',
                            style: interStyle(
                              w400,
                              12,
                              color: Color(0xFF19008F),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          12.heightSpace(),
          SizedBox(
            width: double.infinity,
            child: Text(
              Platform.isIOS
                  ? local(context).store_tip5
                  : local(context).store_tip4,
              style: inter400_10,
              textAlign: TextAlign.center,
            ),
          ),
          39.heightSpace(),
        ],
      ),
    );
  }

  // 初始化: 套餐列表
  Widget initPackagesView(StoreProvider readProvider) {
    List<Widget> widgets = [];

    // for (int i = 0; i < readProvider.productItems.length; i++) {
    //   var item = readProvider.items[i];
    for (var item in readProvider.items) {
      // if (item.title != '5000金币' &&
      //     item.title != '1000金币' &&
      //     item.title != '10000金币' &&
      //     item.title != '50 coins' &&
      //     item.title != '周订阅99') {
      //   continue;
      // }
      if (widgets.isNotEmpty) {
        widgets.add(8.heightSpace());
      }

      widgets.add(initPaymentCell(0, readProvider, item, true));
    }

    return Column(children: widgets);
  }

  //
  Widget initPaymentCell(
    int index,
    StoreProvider readProvider,
    SubscriptionPackageModel item,
    bool isEnabled,
  ) {
    // var ii = readProvider.productItems[index];
    // print(ii.title);
    Color textColor = Colors.red;
    String imageColor = '';

    // 臨時測試
    item.day = 1;
    // if (item.title == '5000金币') {
    //   item.day = 1;
    // } else if (item.title == '1000金币') {
    //   item.day = 3;
    // } else if (item.title == '10000金币') {
    //   item.day = 7;
    // } else if (item.title == '50 coins') {
    //   item.day = 30;
    // } else if (item.title == '周订阅99') {
    //   item.day = 365;
    // } else {
    //   return Container();
    // }

    // 根據天數選擇背景圖和文字顏色
    switch (item.day) {
      case 1:
        textColor = Color(0xFF6D5000);
        imageColor = 'gold';
        break;
      case 3:
        textColor = Color(0xFF0C4565);
        imageColor = 'sky';
        break;
      case 7:
        textColor = Color(0xFF6F2C00);
        imageColor = 'skin';
        break;
      case 30:
        textColor = Color(0xFF0E0E60);
        imageColor = 'blue';
        break;
      case 365:
        textColor = Color(0xFF4A156B);
        imageColor = 'purple';
        break;
    }

    return GestureDetector(
      onTap: () {
        if (isEnabled) {
          readProvider.didPressedPackage(item);
        }
      },
      child: Opacity(
        opacity: isEnabled ? 1 : 0.5,
        child: Container(
          height: 72,
          margin: EdgeInsets.symmetric(horizontal: 18),
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
          clipBehavior: Clip.hardEdge,
          child: Stack(
            children: [
              Positioned.fill(
                child: Image.asset(
                  'assets/images/store/background_$imageColor.png',
                  fit: BoxFit.fill,
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 22),
                alignment: Alignment.center,
                child: Row(
                  children: [
                    Image.asset('assets/images/store/icon_bonus.png'),
                    16.widthSpace(),
                    Text(
                      item.title,
                      style: interStyle(w700, 18, color: textColor),
                    ),
                    Spacer(),
                    Row(
                      children: [
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            6.heightSpace(),
                            Text(
                              '₱',
                              style: interStyle(w400, 16, color: textColor),
                            ),
                          ],
                        ),
                        Text(
                          item.amount.formatThousandsPlaceholder(),
                          style: interStyle(w700, 24, color: textColor),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
