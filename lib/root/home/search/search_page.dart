import 'dart:math';

import 'package:dashflix/models/more_you_like_media_model.dart';
import 'package:dashflix/root/home/media_cover.dart';
import 'package:dashflix/root/home/search/search_provider.dart';
import 'package:dashflix/root/home/widgets/home_search_bar.dart';
import 'package:dashflix/root/profile/background_top_image.dart';
import 'package:dashflix/utils/colors.dart';
import 'package:dashflix/utils/digiplus_widgets/digiplus_refresh_header.dart';
import 'package:dashflix/utils/extension/double.dart';
import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/extension/text.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:dashflix/utils/utils.dart';
import 'package:dashflix/utils/widgets/empty_view.dart';
import 'package:dashflix/utils/widgets/size_32_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:provider/provider.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    var readProvider = context.read<SearchProvider>();
    var watchProvider = context.watch<SearchProvider>();

    return Scaffold(
      backgroundColor: COLOR_PRIMARY,
      body: Stack(
        children: [
          BackgroundTopImage(),

          Column(
            children: [
              //
              MediaQuery.of(context).padding.top.heightSpace(),

              // 搜索條
              initSearchBar(readProvider, context),

              // 結果列表
              Expanded(
                child: SmartRefresher(
                  controller: readProvider.refreshController,
                  onRefresh: () => readProvider.onRefresh(),
                  onLoading: () => readProvider.onLoading(),
                  enablePullUp: watchProvider.textController.text.isEmpty
                      ? false
                      : watchProvider.items.length % 10 == 0,
                  header: DigiplusRefreshHeader(),
                  child: watchProvider.textController.text.isEmpty
                      ? initSuggestView(readProvider, watchProvider, context)
                      : watchProvider.items.isEmpty
                      ? EmptyView()
                      : initMediahView(readProvider, watchProvider),
                ),
              ),

              //
              MediaQuery.of(context).padding.bottom.heightSpace(),
            ],
          ),
        ],
      ),
    );
  }

  // 頂部: 搜索條
  Widget initSearchBar(SearchProvider readProvider, BuildContext context) {
    return Container(
      height: 48,
      padding: EdgeInsets.symmetric(horizontal: 12),
      alignment: Alignment.center,
      child: Row(
        children: [
          Size32Button(
            child: Icon(
              Icons.arrow_back_ios_new,
              color: Colors.white,
              size: 24,
            ),
            onTap: () => Get.back(),
          ),
          12.widthSpace(),
          Expanded(
            child: SizedBox(
              height: 42,
              child: HomeSearchBar(
                controller: readProvider.textController,
                didChangedKeyword: (text) =>
                    readProvider.didChangedKeyword(text),
                didPressedSearch: () => readProvider.didPressedSearch(),
                didPressedClear: () => readProvider.didPressedClear(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 推薦視頻
  Widget initSuggestView(
    SearchProvider readProvider,
    SearchProvider watchProvider,
    BuildContext context,
  ) {
    var items = readProvider.suggestItems;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 歷史搜索詞
        initHistoryView(readProvider, watchProvider, context),

        //
        16.heightSpace(),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Text(local(context).dramas_on_trend, style: inter400_12_50),
        ),

        // 推薦視頻列表
        Expanded(
          child: GridView.builder(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 16.0,
              crossAxisSpacing: 10.0,
              childAspectRatio: 108.0 / 209.0,
            ),
            shrinkWrap: true,
            itemCount: items.length,
            itemBuilder: (context, index) {
              return initSuggestCell(readProvider, items[index]);
            },
          ),
        ),
      ],
    );
  }

  //
  Widget initHistoryView(
    SearchProvider readProvider,
    SearchProvider watchProvider,
    BuildContext context,
  ) {
    if (watchProvider.historyItems.isEmpty) return Container();

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          16.heightSpace(),
          Text(local(context).search_history, style: inter400_12_50),
          12.heightSpace(),
          LayoutBuilder(
            builder: (context, constraints) {
              return initHistoryKeywords(readProvider, constraints.maxWidth);
            },
          ),
        ],
      ),
    );
  }

  //
  Widget initHistoryKeywords(SearchProvider readProvider, double maxWidth) {
    List<Widget> widgets = [];

    double x = 0;
    double y = 0;
    double interval = 8;
    double maxHeight = 3 * 32 + 2 * interval;
    for (var text in readProvider.historyItems) {
      var textSize = text.size(inter400_12);
      var itemWidth = 8 + textSize.width + 1 + 32;

      //
      if (x + itemWidth > maxWidth) {
        x = 0;
        y += 32 + interval;
      }

      //
      widgets.add(
        Positioned(
          left: x,
          top: y,
          child: initHistoryKeyword(readProvider, text),
        ),
      );

      x += itemWidth + interval;
    }

    return SizedBox(
      width: maxWidth,
      height: min(maxHeight, y + 32), // 按需求有最大高度
      child: Stack(children: widgets),
    );
  }

  //
  Widget initHistoryKeyword(SearchProvider readProvider, String text) {
    return GestureDetector(
      onTap: () => readProvider.didPressedHistorKeyword(text),
      child: Container(
        height: 32,
        padding: EdgeInsets.only(left: 8),
        decoration: BoxDecoration(
          color: Colors.transparent,
          border: Border.all(color: Color(0xFFFFFFFF).withAlpha(97), width: 1),
          borderRadius: BorderRadius.circular(4),
        ),
        child: Row(
          children: [
            Text(text, style: inter400_12),
            Size32Button(
              child: Icon(Icons.close, color: Color(0xFF808080), size: 16),
              onTap: () => readProvider.didPressedDeleteHistory(text),
            ),
          ],
        ),
      ),
    );
  }

  //
  Widget initSuggestCell(
    SearchProvider readProvider,
    MoreYouLikeMediaModel item,
  ) {
    return GestureDetector(
      onTap: () => readProvider.didPressedMedia(item),
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AspectRatio(
            aspectRatio: 108.0 / 143.0,
            child: MediaCover(
              imageUrl: item.cover_img,
              playCount: item.play_count,
              tagText: item.tag_title,
              tagBackgroundIndex: item.tag_color,
            ),
          ),
          // 8.heightSpace(),
          Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 34,
                child: Text(
                  item.theater_name,
                  style: interStyle(w500, 12, height: 20.0 / 12.0),
                  maxLines: 2,
                ),
              ),
              4.heightSpace(),
              Text(item.key_words, style: inter400_12_50, maxLines: 1),
            ],
          ),
        ],
      ),
    );
  }

  // 搜索的視頻
  Widget initMediahView(
    SearchProvider readProvider,
    SearchProvider watchProvider,
  ) {
    return ListView.separated(
      padding: EdgeInsets.all(16),
      separatorBuilder: (context, index) => 16.heightSpace(),
      itemCount: watchProvider.items.length,
      itemBuilder: (context, index) {
        return initMediahCell(readProvider, readProvider.items[index]);
      },
    );
  }

  Widget initMediahCell(
    SearchProvider readProvider,
    MoreYouLikeMediaModel item,
  ) {
    return GestureDetector(
      onTap: () => readProvider.didPressedMedia(item),
      child: Container(
        color: Colors.transparent,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 左側: 封面圖
            SizedBox(
              width: 108,
              height: 143,
              child: MediaCover(
                imageUrl: item.cover_img,
                tagText: item.tag_title,
                tagBackgroundIndex: item.tag_color,
                playCount: item.play_count,
              ),
            ),
            8.widthSpace(),

            // 右側: 劇集標題和描述
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.theater_name,
                    style: inter500_12,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),

                  8.heightSpace(),
                  Text(
                    item.key_words,
                    style: inter400_12_50,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  8.heightSpace(),
                  Text(item.intro, style: inter400_12_50, maxLines: 5),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
