import 'package:dashflix/models/home_channel_column_model.dart';
import 'package:dashflix/models/media_model.dart';
import 'package:dashflix/root/home/media_cover.dart';
import 'package:dashflix/root/home/home_channel/home_channel_provider.dart';
import 'package:dashflix/root/home/scroll_banner_widget.dart';
import 'package:dashflix/utils/digiplus_widgets/digiplus_refresh_header.dart';
import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/fonts.dart';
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

    readProvider.setBuildContext(context);

    return SmartRefresher(
      controller: readProvider.refreshController,
      onRefresh: () => readProvider.onRefresh(),
      onLoading: () => readProvider.onLoading(),
      header: DigiplusRefreshHeader(),
      child: watchProvider.items.isEmpty
          ? EmptyView()
          : ListView.builder(
              itemCount: readProvider.items.length,
              itemBuilder: (context, index) {
                return index == 0
                    ? ScrollBannerWidget(
                        readProvider.items[0].columns,
                        onTap: (item) {
                          readProvider.didPressedMedia(item);
                        },
                      )
                    : initGridView(readProvider, watchProvider);
              },
            ),
    );
  }

  Widget initGridView(
    HomeChannelProvider readProvider,
    HomeChannelProvider watchProvider,
  ) {
    return GridView.builder(
      padding: EdgeInsets.symmetric(horizontal: 16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 16.0,
        crossAxisSpacing: 10.0,
        childAspectRatio: 108.0 / 209.0,
      ),
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: watchProvider.items[1].columns.length,
      itemBuilder: (context, index) {
        return initCell(readProvider, watchProvider.items[1].columns[index]);
      },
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
              tag: item.tag_title,
            ),
          ),
          8.heightSpace(),
          Text(item.column_title, style: inter500_12, maxLines: 2),
          4.heightSpace(),
          Text(item.column_remake, style: inter400_12_50, maxLines: 1),
        ],
      ),
    );
  }
}
