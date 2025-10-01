import 'dart:async';
import 'dart:ui';

import 'package:dashflix/root/home/media_cover.dart';
import 'package:dashflix/root/short/dialog/media_detail_dialog.dart';
import 'package:dashflix/root/short/dialog/episodes_dialog.dart';
import 'package:dashflix/root/short/dialog/unlock_drama_dialog.dart';
import 'package:dashflix/utils/digiplus_widgets/digiplus_network_image.dart';
import 'package:dashflix/root/short/media_progress_bar.dart';
import 'package:dashflix/root/short/media_detail/media_detail_provider.dart';
import 'package:dashflix/utils/digiplus_widgets/digiplus_navigation_bar.dart';
import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:dashflix/utils/utils.dart';
import 'package:dashflix/utils/widgets/alert_text.dart';
import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:provider/provider.dart';
import 'package:video_player/video_player.dart';

class ShortDetailPage extends StatefulWidget {
  const ShortDetailPage({super.key});

  @override
  ShortDetailPageState createState() => ShortDetailPageState();
}

class ShortDetailPageState extends State<ShortDetailPage>
    with SingleTickerProviderStateMixin {
  late Animation<double> visAnimation;
  late AnimationController visController;
  Timer? timer;

  @override
  void initState() {
    super.initState();

    //
    visController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    visAnimation = Tween<double>(begin: 1, end: 0).animate(visController)
      ..addListener(listenerAnimation);

    // 自動隱藏控制層
    // autoHideControl();
  }

  @override
  void dispose() {
    timer?.cancel();
    visAnimation.removeListener(listenerAnimation);
    super.dispose();
  }

  // 自動控制隱藏或展示控制層
  void autoControl() {
    if (visController.value >= 1.0) {
      showControl();
    } else {
      hideControl();
    }
  }

  // 延遲 N 秒後隱藏
  void autoHideControl({int seconds = 3}) {
    timer?.cancel();
    timer = Timer.periodic(Duration(seconds: seconds), (_) {
      timer?.cancel();
      hideControl();
    });
  }

  // 取消自動隱藏控制層
  void stopAutoHideControl() {
    timer?.cancel();
  }

  // 展示控制層
  void showControl() {
    // print('showControl');
    visController.reverse();
    autoHideControl();
  }

  // 隱藏控制層
  void hideControl() {
    // print('hideControl');
    timer?.cancel();
    visController.forward();
  }

  //
  void listenerAnimation() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    MediaDetailProvider watchProvider = context.watch<MediaDetailProvider>();
    MediaDetailProvider readProvider = context.read<MediaDetailProvider>();

    return Scaffold(
      backgroundColor: Color(0xFF4E4E4E),
      body: Stack(
        children: [
          // 數據列表
          PageView.builder(
            scrollDirection: Axis.vertical,
            itemCount: watchProvider.chapters.length,
            itemBuilder: (context, index) {
              return initCell(index, readProvider, watchProvider);
            },
            onPageChanged: (value) {
              showControl();
              readProvider.didChangedPage(value);
            },
          ),

          // 頂部導航
          Positioned(
            child: Opacity(
              opacity: visAnimation.value,
              child: DigiplusNavigationBar.push(
                'EP ${watchProvider.currentIndex + 1}/${watchProvider.chapters.length}',
                onTap: () {
                  visController.value >= 1.0 ? showControl() : Get.back();
                },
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
  ) {
    var bottom = MediaQuery.of(context).padding.bottom;

    return Stack(
      children: [
        // 最底層: 在尚未開始播放時，展示封面圖；開始播放後，展示視頻畫面
        initBackgroundView(watchProvider),

        // 次底層: 毛玻璃 => 在開始播放之後才生成
        initFrostedGlassView(watchProvider),

        // 中間: 播放器
        initPlayerView(watchProvider),

        // 中間: 控制層
        initControlView(readProvider, watchProvider),

        // 右側: 觀影數、劇集清單
        initRightView(readProvider, watchProvider, context),

        // 底部: 劇集訊息
        initBottonView(readProvider, watchProvider, bottom),

        // 底部: 播放進度
        initProgressBar(readProvider, watchProvider, bottom),
      ],
    );
  }

  // 最底層: 在尚未開始播放時，展示封面圖；開始播放後，展示視頻畫面
  Widget initBackgroundView(MediaDetailProvider watchProvider) {
    return Positioned.fill(
      child:
          !watchProvider.didInitPlayer ||
              watchProvider.videoPlayerController == null
          ? Container(
              color: Color(0xFF4E4E4E),
              child: MediaCover(
                watchProvider.chapters.length > watchProvider.currentIndex
                    ? watchProvider
                          .chapters[watchProvider.currentIndex]
                          .cover_img
                    : '',
                fit: BoxFit.contain,
              ),
            )
          : AspectRatio(
              aspectRatio:
                  watchProvider.videoPlayerController!.value.aspectRatio,
              child: VideoPlayer(watchProvider.videoPlayerController!),
            ),
    );
  }

  // 次底層: 毛玻璃 => 在開始播放之後才生成
  Widget initFrostedGlassView(MediaDetailProvider watchProvider) {
    return !watchProvider.didInitPlayer ||
            watchProvider.videoPlayerController == null
        ? Container()
        : Positioned.fill(
            child: ClipRRect(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0),
                child: SizedBox(),
              ),
            ),
          );
  }

  // 中間: 播放器
  Widget initPlayerView(MediaDetailProvider watchProvider) {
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
        onTap: () => didPressedControlView(readProvider),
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
                    autoHideControl();
                  },
                  child: Image.asset(iconAsset),
                ),
        ),
      ),
    );
  }

  // 點擊: 控制層(任意位置)
  void didPressedControlView(MediaDetailProvider readProvider) {
    // 1. 播放器尚未初始化
    // 2. 視頻暫停播放 => 繼續播放
    // 3. 控制層未展示中 => 展示控制層
    // 4. 控制層展示中 => 暫停視頻
    // 5. 隱藏控制層
    if (!readProvider.didInitPlayer) {
      print('1. 播放器尚未初始化');
      autoControl();
    } else if (readProvider.isPause) {
      print('2. 視頻暫停播放 => 繼續播放');
      readProvider.didPressedPlay();
      autoHideControl();
    } else if (visController.isForwardOrCompleted) {
      print('3. 控制層未展示中 => 展示控制層');
      showControl();
    } else if (visController.value == 0.0) {
      print('4. 控制層展示中 => 暫停視頻');
      readProvider.didPressedPause();
    } else {
      print('5. 隱藏控制層');
      hideControl();
    }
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
        opacity: visAnimation.value,
        child: Column(
          children: [
            // 詳情
            initRightViewCell(
              watchProvider.item.is_collect == 1
                  ? 'icon_cancel_collect_40'
                  : 'icon_save_48',
              '12.6k',
              onTap: () => readProvider.didPressedCollect(),
            ),
            17.heightSpace(),

            // 劇集列表
            initRightViewCell(
              'icon_episodes_48',
              local(context).episodes,
              onTap: () => didPressedList(readProvider, context),
            ),

            // 測試
            17.heightSpace(),
            initRightViewCell(
              'icon_save_48',
              '解鎖彈窗',
              onTap: () => didPressedUnlockSuccessed(readProvider, context),
            ),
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
  Widget initBottonView(
    MediaDetailProvider readProvider,
    MediaDetailProvider watchProvider,
    double bottom,
  ) {
    return Positioned(
      bottom: bottom + 82,
      left: 0,
      right: 0,
      child: GestureDetector(
        onTap: () {
          if (visController.value <= 0) {
            readProvider.didPressedDetail(context);
          }
        },
        child: Opacity(
          opacity: visAnimation.value,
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
                AlertText(
                  watchProvider.item.theater_name,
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
        opacity: visAnimation.value,
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: MediaProgressBar(
            readProvider.videoPlayerController,
            isEnabled: visController.value <= 0.0,
            didStartDrag: () {
              stopAutoHideControl();
              readProvider.didStartDrag();
            },
            didFinishedDrag: (seconds) {
              autoHideControl();
              print('跳轉到 $seconds 秒');
              readProvider.didFinishedDrag(seconds);
            },
          ),
        ),
      ),
    );
  }

  // 點擊: 劇集詳情
  void didPressedDetail(BuildContext context) {
    // 防呆: 控制層在隱藏狀態下被點擊
    if (visController.value >= 1.0) {
      showControl();
      return;
    }

    // 正常流程
    stopAutoHideControl();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) {
        return MediaDetailDialog(
          statusBarHeight: MediaQuery.of(context).padding.top,
        );
      },
    ).then((_) {
      autoHideControl();
    });
  }

  // 點擊: 劇集列表
  void didPressedList(MediaDetailProvider readProvider, BuildContext context) {
    // 防呆: 控制層在隱藏狀態下被點擊
    if (visController.value >= 1.0) {
      showControl();
      return;
    }

    // 正常流程
    stopAutoHideControl();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return EpisodesDialog(
          readProvider.chapters,
          currentIndex: readProvider.currentIndex,
          didPressedAt: (index) {
            print(index);
          },
        );
      },
    ).then((_) {
      autoHideControl();
    });
  }

  // 點擊: 解鎖成功
  void didPressedUnlockSuccessed(
    MediaDetailProvider readProvider,
    BuildContext context,
  ) {
    // 防呆: 控制層在隱藏狀態下被點擊
    if (visController.value >= 1.0) {
      showControl();
      return;
    }

    // 正常流程
    stopAutoHideControl();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) {
        return UnlockDramaDialog(index: readProvider.currentIndex + 1);
      },
    ).then((_) {
      autoHideControl();
    });
  }
}
