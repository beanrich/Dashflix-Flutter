import 'package:dashflix/models/home_channel_column_model.dart';
import 'package:dashflix/models/home_channel_media_model.dart';
import 'package:dashflix/root/home/media_cover.dart';
import 'package:dashflix/root/home/home_channel/home_channel_provider.dart';
import 'package:dashflix/root/home/scroll_banner_widget.dart';
import 'package:dashflix/utils/digiplus_widgets/digiplus_refresh_header.dart';
import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:dashflix/utils/widgets/alert_text.dart';
import 'package:dashflix/utils/widgets/empty_view.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class HomeChannelView extends StatelessWidget {
  const HomeChannelView({super.key});

  @override
  Widget build(BuildContext context) {
    HomeChannelProvider readProvider = context.read<HomeChannelProvider>();
    HomeChannelProvider watchProvider = context.watch<HomeChannelProvider>();

    return SmartRefresher(
      controller: readProvider.refreshController,
      onRefresh: () => readProvider.onRefresh(),
      header: DigiplusRefreshHeader(),
      child: watchProvider.items.isEmpty
          ? EmptyView()
          : ListView.builder(
              itemCount: readProvider.items.length,
              itemBuilder: (context, index) {
                var item = readProvider.items[index];

                return item.show_type == 1
                    ? ScrollBannerWidget(
                        item.columns,
                        onTap: (item) {
                          readProvider.didPressedMedia(item);
                        },
                      )
                    : initGridView(
                        readProvider,
                        watchProvider,
                        readProvider.items[index],
                      );
              },
            ),
    );
  }

  Widget initGridView(
    HomeChannelProvider readProvider,
    HomeChannelProvider watchProvider,
    HomeChannelMediaModel item,
  ) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 區塊標題
        if (item.column_type_name.isNotEmpty)
          Column(
            children: [
              Padding(
                padding: EdgeInsetsGeometry.only(left: 16),
                child: Text(item.column_type_name, style: inter700_16),
              ),
              12.heightSpace(),
            ],
          ),
        GridView.builder(
          padding: EdgeInsets.symmetric(horizontal: 16),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            mainAxisSpacing: 16.0,
            crossAxisSpacing: 10.0,
            childAspectRatio: 108.0 / 209.0,
          ),
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: item.columns.length,
          itemBuilder: (context, index) {
            return initCell(readProvider, item.columns[index]);
          },
        ),
      ],
    );
  }

  //
  Widget initCell(
    HomeChannelProvider readProvider,
    HomeChannelColumnModel item,
  ) {
    return GestureDetector(
      onTap: () => readProvider.didPressedMedia(item),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AspectRatio(
            aspectRatio: 108.0 / 143.0,
            child: MediaCover(
              imageUrl: item.img_url,
              playCount: item.jump_info.play_count,
              tagText: item.tag_title,
              tagBackgroundIndex: item.tag_color,
            ),
          ),
          8.heightSpace(),
          SizedBox(
            height: 34,
            child: Text(
              item.jump_info.theater_name,
              style: inter500_12,
              maxLines: 2,
            ),
          ),
          4.heightSpace(),
          Text(item.key_words, style: inter400_12_50, maxLines: 1),
        ],
      ),
    );
  }
}
