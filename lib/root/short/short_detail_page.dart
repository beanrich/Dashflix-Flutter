import 'dart:async';

import 'package:dashflix/root/short/dialog/drama_detail_dialog.dart';
import 'package:dashflix/root/short/dialog/episodes_dialog.dart';
import 'package:dashflix/root/short/dialog/unlock_drama_dialog.dart';
import 'package:dashflix/root/short/digiPlus_network_image.dart';
import 'package:dashflix/root/short/playback_progress_bar.dart';
import 'package:dashflix/utils/digiplus_widgets/navigation_bar.dart';
import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:dashflix/utils/utils.dart';
import 'package:flutter/material.dart';

class ShortDetailPage extends StatefulWidget {
  const ShortDetailPage({super.key});

  @override
  ShortDetailPageState createState() => ShortDetailPageState();
}

class ShortDetailPageState extends State<ShortDetailPage>
    with SingleTickerProviderStateMixin {
  int currentIndex = 0;
  bool isPlaying = true;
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
    autoHideControl();
  }

  @override
  void dispose() {
    timer?.cancel();
    visAnimation.removeListener(listenerAnimation);
    super.dispose();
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
    print('showControl');
    visController.reverse();
    autoHideControl();
  }

  // 隱藏控制層
  void hideControl() {
    print('hideControl');
    timer?.cancel();
    visController.forward();
  }

  //
  void listenerAnimation() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF4E4E4E),
      body: Stack(
        children: [
          // 數據列表
          PageView.builder(
            scrollDirection: Axis.vertical,
            itemCount: 10,
            itemBuilder: (context, index) {
              return initCell(index);
            },
            onPageChanged: (value) {
              showControl();
              setState(() {
                currentIndex = value;
              });
            },
          ),

          // 頂部導航
          Positioned(
            left: 12,
            child: Opacity(
              opacity: visAnimation.value,
              child: DigiPlusNavigationBar(
                'EP ${currentIndex + 1}/256',
                showBack: true,
                isEnabled: visController.value <= 0.0,
              ),
            ),
          ),
        ],
      ),
    );
  }

  //
  Widget initCell(int index) {
    var bottom = MediaQuery.of(context).padding.bottom;

    return Stack(
      children: [
        // 視頻封面
        Positioned.fill(
          child: Container(
            color: Color(0xFF4E4E4E),
            child: DigiplusNetworkImage(
              'https://img.girlstalk.cc/images/media/2017/01/GAKYqMcp.jpg',
              fit: BoxFit.contain,
            ),
          ),
        ),

        // 中間: 播放狀態
        Positioned.fill(child: initControlView()),

        // 右側: 觀影數、劇集清單
        Positioned(
          right: 18,
          bottom: 160,
          child: Opacity(
            opacity: visAnimation.value,
            child: initRightView(context),
          ),
        ),

        // 底部: 劇集訊息和播放進度
        Positioned(
          bottom: bottom + 82,
          left: 0,
          right: 0,
          child: initBottonView(),
        ),

        // 底部: 劇集訊息和播放進度
        Positioned(bottom: bottom, left: 0, right: 0, child: initProgressBar()),
      ],
    );
  }

  // 右側: 觀影數、劇集清單
  Widget initRightView(BuildContext context) {
    // 假數據，劇集列表
    List<int> items = [];
    for (var i = 0; i < 10; i++) {
      items.add(i);
    }

    return Column(
      children: [
        // 詳情
        initRightViewCell(
          'icon_save_48',
          '12.6k',
          onTap: () => didPressedDetail(),
        ),
        17.heightSpace(),

        // 劇集列表
        initRightViewCell(
          'icon_episodes_48',
          local(context).episodes,
          onTap: () => didPressedList(items),
        ),

        // 測試
        17.heightSpace(),
        initRightViewCell(
          'icon_save_48',
          '解鎖彈窗',
          onTap: () => didPressedUnlockSuccessed(),
        ),
      ],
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

  // 底部: 劇集訊息和播放進度
  Widget initBottonView() {
    return Opacity(
      opacity: visAnimation.value,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Crown of the Burning Winter Queen',
              style: inter500_14,
              maxLines: 1,
            ),
            7.heightSpace(),
            Text(
              'You need to play 1 first and then 2 to win. There is no skill in this game, as long as you dare to bet Come and place …',
              style: inter400_12,
              maxLines: 2,
            ),
          ],
        ),
      ),
    );
  }

  // 底部: 播放進度
  Widget initProgressBar() {
    return Opacity(
      opacity: visAnimation.value,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: PlaybackProgressBar(
          currentSeconds: 34,
          totalSeconds: 500,
          isEnabled: visController.value <= 0.0,
          didStartDrag: () {
            stopAutoHideControl();
          },
          didFinishedDrag: (seconds) {
            autoHideControl();
            print('跳轉到 $seconds 秒');
          },
        ),
      ),
    );
  }

  // 中間: 繼續播放按鈕
  Widget initControlView() {
    return GestureDetector(
      onTap: () {
        visController.isForwardOrCompleted ? showControl() : hideControl();

        return;
        if (isPlaying) {
          showControl();
          // } else {
          setState(() {
            isPlaying = false;
          });
        }
      },
      child: Container(
        color: Colors.transparent,
        child: isPlaying
            ? null
            : GestureDetector(
                onTap: () {
                  setState(() {
                    isPlaying = true;
                  });
                },
                child: Center(
                  child: Image.asset('assets/images/short/icon_play.png'),
                ),
              ),
      ),
    );
  }

  // 點擊: 劇集詳情
  void didPressedDetail() {
    print(visController.value);
    // 防呆: 避免控制層在隱藏狀態下被點擊
    if (visController.value >= 1.0) return;

    stopAutoHideControl();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) {
        return DramaDetailDialog(
          statusBarHeight: MediaQuery.of(context).padding.top,
        );
      },
    ).then((_) {
      autoHideControl();
    });
  }

  // 點擊: 劇集列表
  void didPressedList(List<int> items) {
    // 防呆: 避免控制層在隱藏狀態下被點擊
    if (visController.value >= 1.0) return;

    stopAutoHideControl();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return EpisodesDialog(
          items,
          currentIndex: currentIndex,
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
  void didPressedUnlockSuccessed() {
    // 防呆: 避免控制層在隱藏狀態下被點擊
    if (visController.value >= 1.0) return;

    stopAutoHideControl();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) {
        return UnlockDramaDialog(
          index: currentIndex + 1,
          // statusBarHeight: MediaQuery.of(context).padding.top,
        );
      },
    ).then((_) {
      autoHideControl();
    });
  }
}
