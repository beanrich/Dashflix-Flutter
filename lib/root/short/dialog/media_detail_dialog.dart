import 'package:dashflix/apis/api_interface.dart';
import 'package:dashflix/models/media_detail_model.dart';
import 'package:dashflix/models/media_model.dart';
import 'package:dashflix/models/more_you_like_media_model.dart';
import 'package:dashflix/root/home/media_cover.dart';
import 'package:dashflix/root/profile/background_top_image.dart';
import 'package:dashflix/root/short/media_detail/media_detail_page.dart';
import 'package:dashflix/root/short/media_detail/media_detail_provider.dart';
import 'package:dashflix/utils/colors.dart';
import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/extension/string.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:dashflix/utils/widgets/alert_text.dart';
import 'package:dashflix/utils/widgets/size_32_button.dart';
import 'package:dashflix/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class MediaDetailDialog extends StatefulWidget {
  final MediaDetailModel item;
  final double statusBarHeight;

  const MediaDetailDialog(
    this.item, {
    super.key,
    required this.statusBarHeight,
  });

  @override
  MediaDetailDialogState createState() => MediaDetailDialogState();
}

class MediaDetailDialogState extends State<MediaDetailDialog> {
  List<MoreYouLikeMediaModel> items = [];
  var refreshController = RefreshController();

  @override
  void initState() {
    super.initState();

    loadData();
  }

  void loadData() async {
    items = await api.loadMostPopular();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: widget.statusBarHeight + 48),

      decoration: BoxDecoration(
        color: COLOR_PRIMARY,
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      clipBehavior: Clip.hardEdge,
      child: Stack(
        children: [
          // 漸變背景
          BackgroundTopImage(),

          //
          Container(
            padding: EdgeInsets.only(top: 18, left: 18, right: 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 頂部: 劇集訊息
                initHeaderView(widget.item),
                24.heightSpace(),

                //
                Text(local(context).more_like_this, style: inter700_16),
                16.heightSpace(),

                // 劇集列表
                Expanded(
                  child: SmartRefresher(
                    controller: refreshController,
                    onRefresh: onRefresh,
                    onLoading: onLoading,
                    child: GridView.builder(
                      padding: EdgeInsets.zero,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 3,
                            mainAxisSpacing: 16.0,
                            crossAxisSpacing: 10.0,
                            childAspectRatio: 108.0 / 209.0,
                          ),
                      shrinkWrap: true,
                      itemCount: items.length,
                      itemBuilder: (context, index) {
                        return initCell(items[index]);
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),

          // 右上: 關閉按鈕
          Positioned(
            top: 12,
            right: 12,
            child: Size32Button(
              assets: 'assets/images/utils/icon_close.png',
              onTap: () => Get.back(),
            ),
          ),
        ],
      ),
    );
  }

  // 頂部: 劇集訊息
  Widget initHeaderView(MediaDetailModel item) {
    return Column(
      children: [
        Row(
          children: [
            // 封面圖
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
            16.widthSpace(),

            // 名稱與描述
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.theater_name, style: inter500_16, maxLines: 2),
                  if (item.key_words.isNotEmpty) 12.heightSpace(),
                  if (item.key_words.isNotEmpty)
                    Text(item.key_words, style: inter400_12_50),
                ],
              ),
            ),
          ],
        ),

        //
        if (item.theater_info.isNotEmpty) 12.heightSpace(),
        if (item.theater_info.isNotEmpty)
          Text(
            item.theater_info.removeAllHtmlTags(),
            style: inter400_12,
            maxLines: 5,
          ),
      ],
    );
  }

  //
  Widget initCell(MoreYouLikeMediaModel item) {
    return GestureDetector(
      onTap: () {
        print(item.banner_img);
        Get.to(
          ChangeNotifierProvider(
            create: (context) =>
                MediaDetailProvider(theaterId: item.theater_id),
            child: MediaDetailPage(),
          ),
          preventDuplicates: false,
        );
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AspectRatio(
            aspectRatio: 108.0 / 143.0,
            child: MediaCover(
              imageUrl: item.cover_img,
              tagText: item.tag_title,
              tagBackgroundIndex: item.tag_color,
              playCount: item.play_count,
            ),
          ),
          8.heightSpace(),
          Text(item.theater_name, style: inter500_12, maxLines: 2),
          4.heightSpace(),
          Text(
            item.intro.removeAllHtmlTags(),
            style: inter400_12_50,
            maxLines: 1,
          ),
        ],
      ),
    );
  }

  // 下拉刷新
  void onRefresh() {
    endRefresh();
  }

  // 上拉加載
  void onLoading() {
    endRefresh();
  }

  // 結束刷新
  void endRefresh() {
    if (refreshController.isRefresh) refreshController.refreshCompleted();
    if (refreshController.isLoading) refreshController.loadComplete();
  }
}
