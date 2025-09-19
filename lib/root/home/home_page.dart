import 'dart:async';
import 'dart:ui';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:dashflix/root/home/home_channel.dart';
import 'package:dashflix/root/home/search_page.dart';
import 'package:dashflix/root/home/update_dialog.dart';
import 'package:dashflix/root/short/short_detail_page.dart';
import 'package:dashflix/utils/colors.dart';
import 'package:dashflix/utils/extension/text.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/size_32_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  HomePageState createState() => HomePageState();
}

class HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  var refreshController = RefreshController();

  // 頻道相關
  var channelItems = ['For You', 'New', 'Original', 'Revenger', 'Kin'];
  int channelIndex = 0;
  var channelItemWidth = [];
  bool isAnimation = false;
  double smileOffset = 0;

  //
  late PageController? pageController;
  bool isDisplayWatchedView = true;

  @override
  void initState() {
    super.initState();

    //
    pageController = PageController(initialPage: 0);

    // 臨時
    initSmileLocation();
  }

  // 臨時
  void initSmileLocation() {
    Timer(Duration(seconds: 1), () {
      moveSmileToPage(channelIndex);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR_PRIMARY,
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                // 搜索條
                initSearchView(),
                12.heightSpace(),

                // 頻道切換
                initChannelSwitchView(),

                //
                Expanded(
                  child: PageView.builder(
                    controller: pageController,
                    onPageChanged: didChangedPage,
                    itemCount: channelItems.length,
                    itemBuilder: (context, index) {
                      return HomeChannel();
                    },
                  ),
                ),
              ],
            ),

            // 底部提示框: 最近看過的影集
            if (isDisplayWatchedView)
              Positioned(
                bottom: 8,
                left: 0,
                right: 0,
                child: initWatchedView(),
              ),
          ],
        ),
      ),
    );
  }

  // 頂部: Logo + 搜索條
  Widget initSearchView() {
    return Container(
      height: 48,
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisSize: MainAxisSize.max,
        children: [
          GestureDetector(
            onTap: () => didPressedLogo(),
            child: Image.asset('assets/images/logo/logo_horizontal.png'),
          ),
          15.widthSpace(),
          Expanded(
            child: GestureDetector(
              onTap: () {
                Get.to(SearchPage());
              },
              child: Container(
                height: 42,
                padding: EdgeInsets.symmetric(horizontal: 15),
                decoration: BoxDecoration(
                  color: Color(0xFF404040).withAlpha(128),
                  borderRadius: BorderRadius.circular(21),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Search Drama,r234234...',
                        style: inter400_16_50,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    16.widthSpace(),
                    Image.asset('assets/images/utils/icon_search_24.png'),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 頻道切換
  Widget initChannelSwitchView() {
    return SizedBox(
      height: 50,
      child: Stack(
        children: [
          // 微笑圖示
          Positioned(
            left: smileOffset,
            top: 27,
            child: Image.asset('assets/images/home/icon_smile.png'),
          ),

          // 頻道標題列表
          ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: channelItems.length,
            itemBuilder: (context, index) {
              return initChannelTitleView(index);
            },
          ),
        ],
      ),
    );
  }

  // 初始化: 頻道標題
  Widget initChannelTitleView(int index) {
    String title = channelItems[index];
    TextStyle style = index == channelIndex ? inter600_18 : inter400_14_50;

    return GestureDetector(
      onTap: () => didPressedChannel(index),
      child: Column(
        children: [
          Container(
            height: 30,
            // color: Colors.red.withAlpha(30 * (index + 1)),
            padding: EdgeInsets.symmetric(horizontal: 12),
            alignment: Alignment.center,
            child: Text(title, style: style),
          ),
        ],
      ),
    );
  }

  // 底部提示框: 最近看過的影集
  Widget initWatchedView() {
    return Center(
      child: Stack(
        children: [
          // 毛玻璃
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0),
              child: SizedBox(width: 343, height: 84),
            ),
          ),

          // 內容
          Container(
            width: 343,
            height: 84,
            padding: EdgeInsets.all(12),
            child: Row(
              children: [
                Container(
                  width: 47,
                  height: 60,
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  clipBehavior: Clip.hardEdge,
                  child: CachedNetworkImage(
                    imageUrl:
                        'https://deslivresdeslivres.wordpress.com/wp-content/uploads/2016/02/zootopia.jpg',
                    fit: BoxFit.cover,
                  ),
                ),
                12.widthSpace(),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Don’t Mess with the CEO’x Wife',
                        style: inter600_12,
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                      5.heightSpace(),
                      Text('EP 6/50', style: inter300_12),
                      Spacer(),
                      Container(
                        width: double.infinity,
                        height: 4,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(2),
                        ),
                        child: Stack(
                          children: [
                            Container(
                              width: 80,
                              height: 4,
                              decoration: BoxDecoration(
                                color: Color(0xFF60EFFF),
                                borderRadius: BorderRadius.circular(2),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                6.widthSpace(),
                Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    GestureDetector(
                      onTap: () {
                        Get.to(ShortDetailPage());
                      },
                      child: Container(
                        width: 72,
                        height: 23,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Color(0xFF5718CC), Color(0xFF9459FF)],
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        alignment: Alignment.center,
                        child: Text('Go On', style: inter500_12),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // 右上: 關閉按鈕
          Positioned(
            right: 0,
            child: Size32Button(
              assets: 'assets/images/utils/icon_close.png',
              onTap: () {
                setState(() {
                  isDisplayWatchedView = false;
                });
              },
            ),
          ),
        ],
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

  // 點擊: 頻道標題
  void didPressedChannel(int index) {
    // 防呆: 點擊同一頁
    if (index == channelIndex) return;

    // 移動微笑符號到指定頁面
    moveSmileToPage(index);

    isAnimation = true;

    // 動畫滾到選中頁面
    pageController
        ?.animateToPage(
          index,
          duration: Duration(milliseconds: 500),
          curve: Curves.fastOutSlowIn,
        )
        .then((value) {
          isAnimation = false;
        });
  }

  // 切換頻道列表
  void didChangedPage(int index) {
    // 動畫中不觸發
    if (isAnimation) return;

    // 移動微笑符號到指定頁面
    moveSmileToPage(index);

    setState(() {
      channelIndex = index;
    });
  }

  // 計算: 各頻道標題所佔用的寬度
  void calculateAllChannelsTitleWidth(int targetPageIndex) {
    channelItemWidth.clear();
    for (var i = 0; i < channelItems.length; i++) {
      TextStyle style = i == targetPageIndex ? inter600_18 : inter400_14_50;

      Size textSize = channelItems[i].size(style);

      channelItemWidth.add(12 + textSize.width + 12);
    }
  }

  // 移動微笑符號到指定頁面
  void moveSmileToPage(int index) {
    // 防呆: 動畫滾動中
    if (isAnimation) return;

    double offset = 0;

    // 每次皆重新計算各頻道標題所佔用的寬度，因為選中的頻道文字會被放大
    calculateAllChannelsTitleWidth(index);

    // 計算偏移量
    for (var i = 0; i < channelItems.length; i++) {
      if (i == index) {
        offset += 0.5 * channelItemWidth[i];
        break;
      } else {
        offset += channelItemWidth[i];
      }
    }

    // 微笑符號寬 16
    offset -= index == channelItems.length - 1 ? 0 : 8;

    setState(() {
      smileOffset = offset;
      channelIndex = index;
    });
  }

  // 點擊: 左上 Logo
  void didPressedLogo() {
    // 顯示升級彈窗
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return UpdateDialog();
      },
    );
  }
}
