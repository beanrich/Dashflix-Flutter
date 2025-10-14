import 'package:dashflix/models/media_model.dart';
import 'package:dashflix/models/more_you_like_media_model.dart';
import 'package:dashflix/root/home/media_cover.dart';
import 'package:dashflix/root/home/search/search_provider.dart';
import 'package:dashflix/root/home/widgets/home_search_bar.dart';
import 'package:dashflix/root/profile/background_top_image.dart';
import 'package:dashflix/utils/colors.dart';
import 'package:dashflix/utils/digiplus_widgets/digiplus_refresh_header.dart';
import 'package:dashflix/utils/extension/double.dart';
import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:dashflix/utils/widgets/alert_text.dart';
import 'package:dashflix/utils/widgets/empty_view.dart';
import 'package:dashflix/utils/widgets/size_32_button.dart';
import 'package:dashflix/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:provider/provider.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    SearchProvider readProvider = context.read<SearchProvider>();
    SearchProvider watchProvider = context.watch<SearchProvider>();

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
                  enablePullUp: watchProvider.items.length % 10 == 0,
                  header: DigiplusRefreshHeader(),
                  child: watchProvider.items.isEmpty
                      ? EmptyView()
                      : ListView.separated(
                          padding: EdgeInsets.all(16),
                          separatorBuilder: (context, index) =>
                              16.heightSpace(),
                          itemCount: watchProvider.items.length,
                          itemBuilder: (context, index) {
                            return initCell(
                              readProvider,
                              readProvider.items[index],
                            );
                          },
                        ),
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
              ),
            ),
          ),
        ],
      ),
    );
    return Container(
      height: 48,
      padding: EdgeInsets.symmetric(horizontal: 12),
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
            child: Container(
              height: 42,
              padding: EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Color(0x80404040),
                borderRadius: BorderRadius.circular(21),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: TextField(
                      controller: readProvider.textController,
                      style: inter400_16,
                      decoration: InputDecoration(
                        hintText: local(context).search_tip,
                        hintStyle: inter400_16_50,
                        border: InputBorder.none,
                      ),
                      textCapitalization: TextCapitalization.words,
                      onSubmitted: (value) {
                        readProvider.didChangedKeyword(value);
                      },
                    ),
                  ),

                  //
                  readProvider.textController.text.isEmpty
                      ? GestureDetector(
                          // onTap: didPressedSearch,
                          child: Icon(
                            Icons.search,
                            color: Colors.white,
                            size: 24,
                          ),
                        )
                      : GestureDetector(
                          onTap: () => readProvider.textController.clear(),
                          child: Container(
                            width: 20,
                            height: 20,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              Icons.clear,
                              color: Colors.black,
                              size: 18,
                            ),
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

  Widget initCell(
    SearchProvider readProvider,
    MoreYouLikeMediaModel item, {
    bool isHot = false,
    bool isNow = false,
  }) {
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
                tag: item.tags_id,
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
                  AlertText('视频标签', style: inter400_12_50),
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
