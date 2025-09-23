import 'package:dashflix/root/profile/background_top_image.dart';
import 'package:dashflix/root/store/store_provider.dart';
import 'package:dashflix/utils/colors.dart';
import 'package:dashflix/utils/digiplus_widgets/digiplus_refresh_header.dart';
import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/extension/text.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:dashflix/utils/size_32_button.dart';
import 'package:dashflix/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:provider/provider.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class StorePage extends StatelessWidget {
  StorePage({super.key});

  final RefreshController refreshController = RefreshController();

  @override
  Widget build(BuildContext context) {
    return Provider.value(
      value: ChangeNotifierProvider(create: (context) => StoreProvider()),
      child: Scaffold(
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
                            assets:
                                'assets/images/utils/icon_left_arrow_24.png',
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
                      onTap: () =>
                          context.read<StoreProvider>().didPressedInfo(context),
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
                    initMyPlanCell(context),

                    39.heightSpace(),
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
                    initPaymentCell(
                      context,
                      0,
                      local(context).weekly_pass,
                      90,
                      Color(0xFF002594),
                      false,
                    ),
                    16.heightSpace(),
                    initPaymentCell(
                      context,
                      1,
                      local(context).monthly_pass,
                      199,
                      Color(0xFF783F05),
                      false,
                    ),
                    16.heightSpace(),
                    initPaymentCell(
                      context,
                      2,
                      local(context).annual_pass,
                      999,
                      Color(0xFF4E32A7),
                      false,
                    ),

                    // 臨時
                    16.heightSpace(),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 18),
                      child: GestureDetector(
                        onTap: () {
                          context
                              .read<StoreProvider>()
                              .didSubscriptionSuccessful(context);
                        },
                        child: Container(
                          height: 44,
                          color: Colors.green,
                          alignment: Alignment.center,
                          child: Text('臨時: 訂閱成功彈窗'),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 我的訂閱
  Widget initMyPlanCell(BuildContext context) {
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
                            local(context).monthly_pass,
                            style: interStyle(
                              w700,
                              18,
                              color: Color(0xFF19008F),
                            ),
                          ),
                          8.heightSpace(),
                          Text(
                            '${local(context).renewal_data_at}: 03/07, 2025',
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
              local(context).store_tip4,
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
    BuildContext context,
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
          context.read<StoreProvider>().didPressedPackage(index);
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
}
