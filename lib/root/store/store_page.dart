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
    var readProvider = context.read<StoreProvider>();
    var watchProvider = context.watch<StoreProvider>();
    var userProvider = userWatchProvider(context);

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
                  initMineSubscribeCell(context),

                  // 中間: 說明文字
                  initInfoView(context),

                  // 套餐列表
                  initPackagesView(readProvider, context),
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
    if ((userProvider.is_subscription != 1 || userProvider.user_type <= 0) &&
        userProvider.isVip == 0) {
      return Container();
    }

    // 特權類型 和 背景圖片
    String title = '';
    String image = '';
    switch (userProvider.user_type) {
      case 2:
        title = local(context).weekly_pass;
        image = 'assets/images/store/background_skin.png';
        break;
      case 3:
        title = local(context).annual_pass;
        image = 'assets/images/store/background_purple.png';
        break;
      case 4:
        title = local(context).monthly_pass;
        image = 'assets/images/store/background_blue.png';
        break;
      case 5:
        title = local(context).one_day_pass;
        image = 'assets/images/store/background_blue.png';
        break;
      default:
        title = local(context).dashflix_pass;
        image = 'assets/images/store/background_blue.png';
        break;
    }

    // 續約日期
    var date = DateTime.fromMillisecondsSinceEpoch(
      1000 * userProvider.user_svip_expire_time,
    );
    var dateText = '${date.day}/${date.month}, ${date.year}';

    //
    return Padding(
      padding: EdgeInsets.all(20),
      child: Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white.withAlpha(15),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(local(context).my_plan, style: inter600_18),
            12.heightSpace(),
            Container(
              height: 72,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
              ),
              clipBehavior: Clip.hardEdge,
              child: Stack(
                children: [
                  Positioned.fill(child: Image.asset(image, fit: BoxFit.fill)),
                  Row(
                    children: [
                      20.widthSpace(),
                      Image.asset('assets/images/store/icon_bonus_33.png'),
                      16.widthSpace(),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            style: interStyle(
                              w700,
                              18,
                              color: Color(0xFF19008F),
                            ),
                          ),
                          4.heightSpace(),
                          Text(
                            userProvider.isVip == 1
                                ? userProvider.vip_date
                                : '${local(context).renewal_data_at}: $dateText',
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
                textAlign: TextAlign.left,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 中間: 說明文字
  Widget initInfoView(BuildContext context) {
    return SizedBox(
      height: 128,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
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
              colors: [Color(0xFFA800FF), Color(0xFF4464C4), Color(0xFF0BE1AF)],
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
        ],
      ),
    );
  }

  // 初始化: 套餐列表
  Widget initPackagesView(StoreProvider readProvider, BuildContext context) {
    List<Widget> widgets = [];

    // 防呆: 接口尚未返回
    if (readProvider.items.isEmpty) {
      return Container();
    }

    for (var item in readProvider.items) {
      if (widgets.isNotEmpty) {
        widgets.add(8.heightSpace());
      }

      widgets.add(initPaymentCell(readProvider, item, context));
    }

    return Padding(
      padding: EdgeInsets.all(20),
      child: Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white.withAlpha(15),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(local(context).store_tip6, style: inter600_16),
            16.heightSpace(),
            Column(children: widgets),
          ],
        ),
      ),
    );
  }

  //
  Widget initPaymentCell(
    StoreProvider readProvider,
    SubscriptionPackageModel item,
    BuildContext context,
  ) {
    Color textColor = Colors.black;
    String imageColor = '';
    bool isEnabled = context.read<UserProvider>().is_subscription != 1;

    // 根據天數選擇背景圖和文字顏色
    switch (item.gearType) {
      case 9: // 週訂閱
        textColor = Color(0xFF6F2C00);
        imageColor = 'skin';
        break;
      case 10: // 月訂閱
        textColor = Color(0xFF0E0E60);
        imageColor = 'blue';
        break;
      case 11: // 年訂閱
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
                padding: EdgeInsets.symmetric(horizontal: 16),
                alignment: Alignment.center,
                child: Row(
                  children: [
                    Image.asset('assets/images/store/icon_bonus_24.png'),
                    14.widthSpace(),
                    Text(
                      item.title,
                      style: interStyle(w700, 16, color: textColor),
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
                          style: interStyle(w700, 20, color: textColor),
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
