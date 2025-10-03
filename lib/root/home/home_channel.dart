import 'package:dashflix/models/media_model.dart';
import 'package:dashflix/root/home/media_cover.dart';
import 'package:dashflix/root/home/home_channel_provider.dart';
import 'package:dashflix/root/home/scroll_banner_widget.dart';
import 'package:dashflix/utils/digiplus_widgets/digiplus_refresh_header.dart';
import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class HomeChannel extends StatelessWidget {
  const HomeChannel({super.key});

  @override
  Widget build(BuildContext context) {
    HomeChannelProvider readProvider = context.read<HomeChannelProvider>();
    HomeChannelProvider watchProvider = context.watch<HomeChannelProvider>();

    return SmartRefresher(
      controller: readProvider.refreshController,
      onRefresh: () => readProvider.onRefresh(),
      onLoading: () => readProvider.onLoading(),
      header: DigiplusRefreshHeader(),
      child: ListView.builder(
        itemCount: 10,
        itemBuilder: (context, index) {
          return index == 0
              ? ScrollBannerWidget([1, 2, 3])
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
      itemCount: 3,
      itemBuilder: (context, index) {
        return initCell(readProvider, index);
      },
    );
  }

  //
  Widget initCell(HomeChannelProvider readProvider, int index) {
    return GestureDetector(
      onTap: () => readProvider.didPressedMedia(index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AspectRatio(
            aspectRatio: 108.0 / 143.0,
            child: MediaCover(MediaModel()),
          ),
          8.heightSpace(),
          Text(
            'My Ex Begs me to love him again',
            style: inter500_12,
            maxLines: 2,
          ),
          4.heightSpace(),
          Text('Dramas on trend', style: inter400_12_50, maxLines: 1),
        ],
      ),
    );
  }
}
