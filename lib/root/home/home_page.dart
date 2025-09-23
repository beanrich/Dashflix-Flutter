import 'dart:ui';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:dashflix/root/home/home_channel.dart';
import 'package:dashflix/root/home/home_provider.dart';
import 'package:dashflix/root/home/search_page.dart';
import 'package:dashflix/utils/colors.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/size_32_button.dart';
import 'package:dashflix/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  watchProvider(BuildContext context) => context.watch<HomeProvider>();
  readProvider(BuildContext context) => context.read<HomeProvider>();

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
                initSearchView(context),
                12.heightSpace(),

                // 頻道切換
                initChannelSwitchView(context),

                //
                Expanded(
                  child: PageView.builder(
                    controller: context.read<HomeProvider>().pageController,
                    onPageChanged: (index) {
                      context.read<HomeProvider>().didChangedPage(index);
                    },
                    itemCount: watchProvider(context).channelItems.length,
                    itemBuilder: (context, index) {
                      return HomeChannel();
                    },
                  ),
                ),
              ],
            ),

            // 底部提示框: 最近看過的影集
            if (context.watch<HomeProvider>().isDisplayWatchedView)
              Positioned(
                bottom: 8,
                left: 0,
                right: 0,
                child: initWatchedView(context),
              ),
          ],
        ),
      ),
    );
  }

  // 頂部: Logo + 搜索條
  Widget initSearchView(BuildContext context) {
    return Container(
      height: 48,
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisSize: MainAxisSize.max,
        children: [
          GestureDetector(
            onTap: () {
              readProvider(context).didPressedLogo(context);
            },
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
                        local(context).search_tip,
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
  Widget initChannelSwitchView(BuildContext context) {
    return SizedBox(
      height: 50,
      child: Stack(
        children: [
          // 微笑圖示
          Positioned(
            left: watchProvider(context).smileOffset,
            top: 27,
            child: Image.asset('assets/images/home/icon_smile.png'),
          ),

          // 頻道標題列表
          ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: watchProvider(context).channelItems.length,
            itemBuilder: (context, index) {
              return initChannelTitleView(context, index);
            },
          ),
        ],
      ),
    );
  }

  // 初始化: 頻道標題
  Widget initChannelTitleView(BuildContext context, int index) {
    String title = readProvider(context).channelItems[index];
    TextStyle style = index == readProvider(context).channelIndex
        ? inter600_18
        : inter400_14_50;

    return GestureDetector(
      onTap: () {
        context.read<HomeProvider>().didPressedChannel(index);
      },
      child: Column(
        children: [
          Container(
            height: 30,
            padding: EdgeInsets.symmetric(horizontal: 12),
            alignment: Alignment.center,
            child: Text(title, style: style),
          ),
        ],
      ),
    );
  }

  // 底部提示框: 最近看過的影集
  Widget initWatchedView(BuildContext context) {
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
                        readProvider(context).didPressedMedia();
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
                        child: Text(local(context).go_on, style: inter500_12),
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
                readProvider(context).didPressedCoseWatchedView();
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
    // readProvider(context)
    // if (refreshController.isRefresh) refreshController.refreshCompleted();
    // if (refreshController.isLoading) refreshController.loadComplete();
  }
}
