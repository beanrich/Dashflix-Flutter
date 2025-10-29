import 'dart:ui';

import 'package:dashflix/root/home/media_cover.dart';
import 'package:dashflix/root/short/widgets/media_progress_bar.dart';
import 'package:dashflix/root/short/media_detail/media_detail_provider.dart';
import 'package:dashflix/utils/digiplus_widgets/digiplus_navigation_bar.dart';
import 'package:dashflix/utils/digiplus_widgets/digiplus_network_image.dart';
import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/extension/string.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:dashflix/utils/utils.dart';
import 'package:dashflix/utils/widgets/alert_text.dart';
import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:provider/provider.dart';
import 'package:video_player/video_player.dart';

class MediaDetailPage extends StatefulWidget {
  const MediaDetailPage({super.key});

  @override
  MediaDetailPageState createState() => MediaDetailPageState();
}

class MediaDetailPageState extends State<MediaDetailPage>
    with SingleTickerProviderStateMixin {
  @override
  void initState() {
    super.initState();

    // 初始化: 動畫
    context.read<MediaDetailProvider>().initAnimation(this);
  }

  @override
  Widget build(BuildContext context) {
    //
    MediaDetailProvider watchProvider = context.watch<MediaDetailProvider>();
    MediaDetailProvider readProvider = context.read<MediaDetailProvider>();

    // 設置的 Provider 的 BuildContext
    readProvider.setBuildContext(context);

    //
    return Scaffold(
      backgroundColor: Color(0xFF4E4E4E),
      body: Stack(
        children: [
          // 數據列表
          PageView.builder(
            controller: readProvider.pageController,
            scrollDirection: Axis.vertical,
            itemCount: watchProvider.chapters.length,
            itemBuilder: (context, index) {
              return initCell(index, readProvider, watchProvider, context);
            },
            onPageChanged: (index) {
              readProvider.didChangedPage(index, context);
            },
          ),

          // 頂部導航
          Positioned(
            child: Opacity(
              opacity: readProvider.visAnimation.value,
              child: DigiplusNavigationBar.push(
                'EP ${watchProvider.currentIndex + 1}/${watchProvider.chapters.length}',
                onTap: () => readProvider.didPressedBack(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  //
  Widget initCell(
    int index,
    MediaDetailProvider readProvider,
    MediaDetailProvider watchProvider,
    BuildContext context,
  ) {
    var bottom = MediaQuery.of(context).padding.bottom;

    return Stack(
      children: [
        // 最底層: 在尚未開始播放時，展示封面圖；開始播放後，展示視頻畫面
        initBackgroundView(readProvider, watchProvider, index),

        // 次底層: 毛玻璃 => 在開始播放之後才生成
        initFrostedGlassView(readProvider, watchProvider, index),

        // 中間: 播放器
        initPlayerView(watchProvider, index),

        // 中間: 控制層
        initControlView(readProvider, watchProvider, context),

        // 右側: 觀影數、劇集清單
        initRightView(readProvider, watchProvider, context),

        // 底部: 劇集訊息
        initBottomView(readProvider, watchProvider, context, bottom),

        // 底部: 播放進度
        initProgressBar(readProvider, watchProvider, bottom),
      ],
    );
  }

  // 最底層: 在尚未開始播放時，展示封面圖；開始播放後，展示視頻畫面
  Widget initBackgroundView(
    MediaDetailProvider readProvider,
    MediaDetailProvider watchProvider,
    int index,
  ) {
    var isInit = readProvider.didInitPlayer;
    var isReady = isInit && readProvider.videoPlayerController != null;
    var isCurrent = watchProvider.currentIndex == index;
    var isLoadDetail = readProvider.chapters.length > index;
    String imageUrl = isLoadDetail ? readProvider.item.cover_img : '';

    // 非當前 Cell: 展示封面圖
    // 未完成初始化: 展示
    // 其他: 展示播放器
    return Positioned.fill(
      child: isInit && isReady && isCurrent
          ? AspectRatio(
              aspectRatio:
                  watchProvider.videoPlayerController!.value.aspectRatio,
              child: VideoPlayer(watchProvider.videoPlayerController!),
            )
          : Container(
              color: Color(0xFF4E4E4E),
              child: DigiplusNetworkImage(imageUrl, fit: BoxFit.contain),
            ),
    );
  }

  // 次底層: 毛玻璃 => 在開始播放之後才生成
  Widget initFrostedGlassView(
    MediaDetailProvider readProvider,
    MediaDetailProvider watchProvider,
    int index,
  ) {
    var isInit = readProvider.didInitPlayer;
    var isReady = isInit && readProvider.videoPlayerController != null;
    var isCurrent = watchProvider.currentIndex == index;

    return isInit && isReady && isCurrent
        ? Positioned.fill(
            child: ClipRRect(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0),
                child: SizedBox(),
              ),
            ),
          )
        : Container();
  }

  // 中間: 播放器
  Widget initPlayerView(MediaDetailProvider watchProvider, int index) {
    // 防呆: 當前播放的視頻不屬於這個章節
    if (index != watchProvider.currentIndex) return Container();

    return !watchProvider.didInitPlayer ||
            watchProvider.videoPlayerController == null
        ? Container()
        : Positioned.fill(
            child: Center(
              child: AspectRatio(
                aspectRatio:
                    watchProvider.videoPlayerController!.value.aspectRatio,
                child: VideoPlayer(watchProvider.videoPlayerController!),
              ),
            ),
          );
  }

  // 中間: 控制層
  Widget initControlView(
    MediaDetailProvider readProvider,
    MediaDetailProvider watchProvider,
    BuildContext context,
  ) {
    // 播放狀態
    var didInit = watchProvider.didInitPlayer;
    var isPlaying = false;
    if (watchProvider.didInitPlayer &&
        watchProvider.videoPlayerController != null) {
      isPlaying = watchProvider.videoPlayerController!.value.isPlaying;
    }

    var iconAsset = isPlaying
        ? 'assets/images/short/icon_pause_72.png'
        : 'assets/images/short/icon_play_72.png';

    //
    return Positioned.fill(
      child: GestureDetector(
        onTap: () => readProvider.didPressedControlView(context),
        child: Container(
          color: Colors.transparent,
          alignment: Alignment.center,
          child: !didInit
              ? Container()
              : isPlaying
              ? null
              : GestureDetector(
                  onTap: () {
                    // 點擊控制層中間的按鈕
                    readProvider.didPressedPlay();
                    readProvider.autoHideControl();
                  },
                  child: Image.asset(iconAsset),
                ),
        ),
      ),
    );
  }

  // 右側: 觀影數、劇集清單
  Widget initRightView(
    MediaDetailProvider readProvider,
    MediaDetailProvider watchProvider,
    BuildContext context,
  ) {
    return Positioned(
      right: 18,
      bottom: 160,
      child: Opacity(
        opacity: readProvider.visAnimation.value,
        child: Column(
          children: [
            // 收藏
            initRightViewCell(
              watchProvider.item.is_collect == 1
                  ? 'icon_cancel_collect_40'
                  : 'icon_collect_48',
              watchProvider.item.collect_amount.formatReadability(),
              onTap: () => readProvider.didPressedCollect(context),
            ),
            17.heightSpace(),

            // 劇集列表
            initRightViewCell(
              'icon_episodes_48',
              local(context).episodes,
              onTap: () => readProvider.didPressedList(context),
            ),

            // 測試
            // 17.heightSpace(),
            // initRightViewCell(
            //   'icon_save_48',
            //   '解鎖彈窗',
            //   onTap: () => readProvider.showUnlockDialog(context),
            // ),
          ],
        ),
      ),
    );
  }

  // 右側選單的子元件
  Widget initRightViewCell(String image, String title, {Function()? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        color: Colors.transparent,
        child: Column(
          children: [
            Image.asset('assets/images/short/$image.png'),
            4.heightSpace(),
            SizedBox(
              height: 20,
              child: Text(
                title,
                style: inter400_12,
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 底部: 劇集訊息
  Widget initBottomView(
    MediaDetailProvider readProvider,
    MediaDetailProvider watchProvider,
    BuildContext context,
    double bottom,
  ) {
    return Positioned(
      bottom: bottom + 16 + 24,
      left: 0,
      right: 0,
      child: GestureDetector(
        onTap: () => readProvider.didPressedDetail(context),
        child: Opacity(
          opacity: readProvider.visAnimation.value,
          child: Container(
            color: Colors.transparent,
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  watchProvider.item.theater_name,
                  style: inter500_14,
                  maxLines: 1,
                ),
                7.heightSpace(),
                Text(
                  watchProvider.item.theater_info.removeAllHtmlTags(),
                  style: inter400_12,
                  maxLines: 2,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // 底部: 播放進度
  Widget initProgressBar(
    MediaDetailProvider readProvider,
    MediaDetailProvider watchProvider,
    double bottom,
  ) {
    if (!watchProvider.didInitPlayer) return Container();

    return Positioned(
      bottom: bottom,
      left: 0,
      right: 0,
      child: Opacity(
        opacity: readProvider.visAnimation.value,
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: MediaProgressBar(
            readProvider.videoPlayerController,
            isEnabled: readProvider.visController.value <= 0.0,
            didStartDrag: () {
              readProvider.stopAutoHideControl();
              readProvider.didStartDrag();
            },
            didFinishedDrag: (seconds) {
              readProvider.autoHideControl();
              print('跳轉到 $seconds 秒');
              readProvider.didFinishedDrag(seconds);
            },
          ),
        ),
      ),
    );
  }
}
