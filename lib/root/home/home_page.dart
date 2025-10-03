import 'dart:ui';

import 'package:dashflix/models/user_provider.dart';
import 'package:dashflix/models/watch_history_model.dart';
import 'package:dashflix/root/home/home_channel/home_channel_view.dart';
import 'package:dashflix/root/home/home_channel/home_channel_provider.dart';
import 'package:dashflix/root/home/home_provider.dart';
import 'package:dashflix/root/home/search/search_page.dart';
import 'package:dashflix/utils/digiplus_widgets/digiplus_network_image.dart';
import 'package:dashflix/utils/colors.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/widgets/purple_gradient_button.dart';
import 'package:dashflix/utils/widgets/size_32_button.dart';
import 'package:dashflix/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart';
import 'package:provider/provider.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    HomeProvider watchProvider = context.watch<HomeProvider>();
    HomeProvider readProvider = context.read<HomeProvider>();

    return Scaffold(
      backgroundColor: COLOR_PRIMARY,
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                // 搜索條
                initSearchView(readProvider, context),
                12.heightSpace(),

                // 頻道切換
                initChannelSwitchView(readProvider, watchProvider),

                // 子頁面
                Expanded(
                  child: PageView.builder(
                    controller: readProvider.pageController,
                    itemCount: watchProvider.channelItems.length,
                    itemBuilder: (context, index) {
                      return ChangeNotifierProvider(
                        create: (context) => HomeChannelProvider(
                          index,
                          readProvider.channelItems[index].column_type_id,
                        ),
                        child: HomeChannelView(),
                      );
                    },
                    onPageChanged: (index) {
                      readProvider.didChangedPage(index);
                    },
                  ),
                ),
              ],
            ),

            // 底部提示框: 最近看過的劇集( 非訪客才展示 )
            // if (!userWatchProvider(context).isVisitor &&
            //     watchProvider.isDisplayWatchedView &&
            //     watchProvider.watchedHistory.isNotEmpty)
            if (watchProvider.isDisplayWatchedView &&
                watchProvider.watchedHistory.isNotEmpty)
              Positioned(
                bottom: 8,
                left: 0,
                right: 0,
                child: initWatchedView(readProvider, context),
              ),
          ],
        ),
      ),
    );
  }

  // 頂部: Logo + 搜索條
  Widget initSearchView(HomeProvider readProvider, BuildContext context) {
    return Container(
      height: 48,
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisSize: MainAxisSize.max,
        children: [
          GestureDetector(
            onTap: () => readProvider.didPressedLogo(context),
            child: Image.asset('assets/images/logo/logo_horizontal.png'),
          ),
          15.widthSpace(),
          Expanded(
            child: GestureDetector(
              onTap: () => readProvider.didPressedSearchBar(),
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

  // 頻道標題列表
  Widget initChannelSwitchView(
    HomeProvider readProvider,
    HomeProvider watchProvider,
  ) {
    return SizedBox(
      height: 50,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: watchProvider.channelItems.length,
        itemBuilder: (context, index) {
          return initChannelTitleView(readProvider, watchProvider, index);
        },
      ),
    );
  }

  // 初始化: 頻道標題
  Widget initChannelTitleView(
    HomeProvider readProvider,
    HomeProvider watchProvider,
    int index,
  ) {
    String title = readProvider.channelItems[index].column_type_name;
    TextStyle style = index == readProvider.channelIndex
        ? inter600_18
        : inter400_14_50;

    return GestureDetector(
      onTap: () => readProvider.didPressedChannel(index),
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                height: 30,
                padding: EdgeInsets.symmetric(horizontal: 12),
                alignment: Alignment.center,
                child: Text(title, style: style),
              ),
            ],
          ),

          // 微笑圖示
          if (index == watchProvider.channelIndex)
            Positioned(
              bottom: 10,
              left: 0,
              right: 0,
              child: Center(
                child: Image.asset('assets/images/home/icon_smile.png'),
              ),
            ),
        ],
      ),
    );
  }

  // 底部提示框: 最近看過的劇集
  Widget initWatchedView(HomeProvider readProvider, BuildContext context) {
    WatchHistoryModel item = readProvider.watchedHistory.first;

    return Center(
      child: Stack(
        children: [
          // 加個底版，避免穿透點擊
          Container(width: 343, height: 84, color: Colors.transparent),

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
                    borderRadius: BorderRadius.circular(6),
                  ),
                  clipBehavior: Clip.hardEdge,
                  child: DigiplusNetworkImage(item.cover_img),
                ),
                12.widthSpace(),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.theater_name,
                        style: inter600_12,
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                      5.heightSpace(),
                      Text(
                        'EP ${item.recent_chapter_id}/${item.last_chapter}',
                        style: inter300_12,
                      ),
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
                    PurpleGradientButton(
                      width: 72,
                      height: 23,
                      text: local(context).go_on,
                      textStyle: inter500_12,
                      onTap: () => readProvider.didPressedWatchHistory(item),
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
              onTap: () => readProvider.didPressedCoseWatchedView(),
            ),
          ),
        ],
      ),
    );
  }
}
