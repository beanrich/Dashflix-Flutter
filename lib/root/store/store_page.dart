import 'package:dashflix/root/profile/sdfowo.dart';
import 'package:dashflix/utils/colors.dart';
import 'package:dashflix/utils/digiplus_widgets/digiplus_refresh_header.dart';
import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/extension/text.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/utils.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class StorePage extends StatefulWidget {
  const StorePage({super.key});

  @override
  StorePageState createState() => StorePageState();
}

class StorePageState extends State<StorePage> {
  var refreshController = RefreshController();

  @override
  Widget build(BuildContext context) {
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
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                SizedBox(
                  height: 48,
                  child: GestureDetector(
                    onTap: () => didPressedInfo(),
                    child: Container(
                      width: 32,
                      height: 32,
                      color: Colors.transparent,
                      alignment: Alignment.center,
                      child: Image.asset(
                        'assets/images/utils/icon_info_24.png',
                      ),
                    ),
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
              controller: refreshController,
              onRefresh: onRefresh,
              onLoading: onLoading,
              header: DigiplusRefreshHeader(),
              child: ListView(
                children: [
                  // 我的方案
                  initMyPlanCell(),

                  39.heightSpace(),
                  Text(
                    'Unlock All Series!',
                    style: inter400_18,
                    textAlign: TextAlign.center,
                  ),
                  17.heightSpace(),

                  GradientText(
                    'Find Your Perfect Plan',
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
                    'Auto renew, Cancel anytime',
                    style: inter400_10_50,
                    textAlign: TextAlign.center,
                  ),
                  33.heightSpace(),
                  initPaymentCell(
                    0,
                    'Weekly Pass',
                    90,
                    Color(0xFF002594),
                    false,
                  ),
                  16.heightSpace(),
                  initPaymentCell(
                    1,
                    'Monthly Pass',
                    199,
                    Color(0xFF783F05),
                    false,
                  ),
                  16.heightSpace(),
                  initPaymentCell(
                    2,
                    'Annual Pass',
                    999,
                    Color(0xFF4E32A7),
                    false,
                  ),

                  // 臨時
                  GestureDetector(
                    onTap: () {
                      didSubscriptionSuccessful();
                    },
                    child: Container(
                      width: 200,
                      height: 44,
                      color: Colors.green,
                      alignment: Alignment.center,
                      child: Text('臨時: 訂閱成功彈窗'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 我的訂閱
  Widget initMyPlanCell() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('My Plan', style: inter600_18),
          12.heightSpace(),
          Container(
            height: 72,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
            clipBehavior: Clip.hardEdge,
            child: Stack(
              children: [
                Positioned.fill(
                  child: Image.asset(
                    'assets/images/store/background_blue.png',
                    fit: BoxFit.fill,
                  ),
                ),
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
                            'Monthly Pass',
                            style: interStyle(
                              w700,
                              18,
                              color: Color(0xFF19008F),
                            ),
                          ),
                          8.heightSpace(),
                          Text(
                            'Renewal Date: 03/07, 2025',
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
              'To change plans, cancel your current subscription in the Google Play first.',
              style: inter400_10,
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }

  //
  Widget initPaymentCell(
    int index,
    String title,
    int price,
    Color textColor,
    bool isEnabled,
  ) {
    String imageColor = index == 0
        ? 'blue'
        : index == 1
        ? 'yellow'
        : 'purple';

    return GestureDetector(
      onTap: () {
        if (isEnabled) {
          print(index);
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
                    Text(title, style: interStyle(w700, 18, color: textColor)),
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
                          price.toString(),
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

  //
  void onRefresh() {
    endRefresh();
  }

  //
  void onLoading() {
    endRefresh();
  }

  void endRefresh() {
    if (refreshController.isRefresh) refreshController.refreshCompleted();
    if (refreshController.isLoading) refreshController.loadComplete();
  }

  // 點擊: 導航列右側的信息按鈕
  void didPressedInfo() {
    showDialog(
      context: context,
      builder: (context) {
        return Container(
          color: Colors.black.withAlpha(128),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: Color(0xFF1C1D21),
                  borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    SizedBox(
                      height: 48,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Information', style: inter700_20),
                          GestureDetector(
                            onTap: () {
                              Get.back();
                            },
                            child: Container(
                              width: 32,
                              height: 32,
                              color: Colors.transparent,
                              child: Image.asset(
                                'assets/images/utils/icon_close.png',
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      'datadatadatadatadatadatadatadatadatadatadatadatadatadatadatadatadatadatadatadatadatadatadatadatadatadatadatadatadatadatadatadatadatadatadatadatadatadatadatadatadata',
                      style: inter400_14_50,
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // 訂閱成功 => 顯示訂閱成功彈窗
  void didSubscriptionSuccessful() {
    showDialog(
      context: context,
      builder: (context) {
        return GestureDetector(
          onTap: () {
            Get.back();
          },
          child: Container(
            color: Colors.black.withAlpha(128),
            alignment: Alignment.center,
            child: Container(
              width: 338,
              height: 240,
              color: Colors.red,
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 24),
              child: Column(
                children: [
                  Text('Congratulations!', style: inter900_24),
                  20.heightSpace(),
                  Text(
                    'You successfully purchased the MONTHLY PASS.\n\nThe renewal date will be on 03/27, 2025',
                    style: inter500_14,
                    textAlign: TextAlign.center,
                  ),
                  16.heightSpace(),
                  Container(
                    height: 40,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Color(0xFF5718CC), Color(0xFF9459FF)],
                        begin: AlignmentGeometry.centerLeft,
                        end: AlignmentGeometry.centerRight,
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    alignment: Alignment.center,
                    child: Text('Confirm', style: inter500_14),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
