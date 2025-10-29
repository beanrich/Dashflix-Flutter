import 'dart:ui';

import 'package:dashflix/models/home_channel_column_model.dart';
import 'package:dashflix/utils/colors.dart';
import 'package:dashflix/utils/digiplus_widgets/digiplus_network_image.dart';
import 'package:dashflix/root/short/media_provider.dart';
import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:dashflix/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:video_player/video_player.dart';

class MediaPage extends StatelessWidget {
  MediaPage({super.key});

  final PageController pageController = PageController();

  @override
  Widget build(BuildContext context) {
    MediaProvider watchProvider = context.watch<MediaProvider>();
    MediaProvider readProvider = context.read<MediaProvider>();

    return Scaffold(
      backgroundColor: COLOR_PRIMARY,
      body: SmartRefresher(
        controller: readProvider.refreshController,
        onRefresh: () => readProvider.onRefresh(),
        onLoading: () => readProvider.onLoading(),
        child: PageView.builder(
          controller: pageController,
          onPageChanged: (index) => readProvider.didChangedPage(index),
          scrollDirection: Axis.vertical,
          itemCount: watchProvider.items.length,
          itemBuilder: (context, index) {
            return initCell(
              readProvider,
              context,
              readProvider.items[index],
              index,
            );
          },
        ),
      ),
    );
  }

  //
  Widget initCell(
    MediaProvider readProvider,
    BuildContext context,
    HomeChannelColumnModel item,
    int index,
  ) {
    return Stack(
      children: [
        Positioned.fill(
          child: Container(
            color: Color(0xFF4E4E4E),
            child: DigiplusNetworkImage(item.img_url, fit: BoxFit.contain),
          ),
        ),

        if (readProvider.didInitPlayer && index == readProvider.pageIndex)
          Positioned.fill(
            child: ClipRRect(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0),
                child: SizedBox(),
              ),
            ),
          ),

        //
        if (readProvider.didInitPlayer && index == readProvider.pageIndex)
          Positioned.fill(
            child: Center(
              child: AspectRatio(
                aspectRatio: readProvider.playerController!.value.aspectRatio,
                child: VideoPlayer(readProvider.playerController!),
              ),
            ),
          ),

        Positioned(
          left: 12,
          right: 12,
          bottom: 12,
          child: initBottomView(readProvider, context, item),
        ),
      ],
    );
  }

  // 底部: 劇集訊息
  Widget initBottomView(
    MediaProvider readProvider,
    BuildContext context,
    HomeChannelColumnModel item,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        initWatchAllView(readProvider, context, item),
        24.heightSpace(),
        Text(item.jump_info.theater_name, style: inter500_14, maxLines: 1),
        7.heightSpace(),
        Text(item.column_remake, style: inter400_12, maxLines: 2),
      ],
    );
  }

  // 按鈕: 觀看全部
  Widget initWatchAllView(
    MediaProvider readProvider,
    BuildContext context,
    HomeChannelColumnModel item,
  ) {
    return Center(
      child: GestureDetector(
        onTap: () => readProvider.didPressedWatchAll(item),
        child: Container(
          padding: EdgeInsets.all(1),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            gradient: LinearGradient(
              colors: [Color(0xFF9911E0), Color(0xFF4464C4), Color(0xFF0BE1AF)],
              begin: AlignmentGeometry.topLeft,
              end: AlignmentGeometry.bottomRight,
            ),
          ),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            decoration: BoxDecoration(
              color: Color(0xFF1C1D21),
              borderRadius: BorderRadius.circular(17),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset('assets/images/short/icon_media.png'),
                8.widthSpace(),
                Text(
                  local(
                    context,
                  ).watch_all_n_episodes(item.jump_info.last_chapter),
                  style: inter500_12,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
