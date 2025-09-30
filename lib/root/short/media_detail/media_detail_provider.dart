import 'dart:async';

import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class MediaDetailProvider extends ChangeNotifier {
  // 數據相關
  List<int> items = [];
  String mediaUrl = '';

  // 動畫相關
  // late Animation<double> visAnimation;
  // late AnimationController visController;
  Timer? timer;

  // 播放器相關
  bool didInitPlayer = false; // 是否已初始化播放器
  late VideoPlayerController? videoPlayerController;
  bool isDisposed = false;

  // 是否暫停播放
  bool get isPause => didInitPlayer
      ? !(videoPlayerController?.value.isPlaying ?? false)
      : false;

  // 頁面索引
  int currentIndex = 0;

  //
  ShortDetailProvider() {
    // 假數據
    for (var i = 0; i < 10; i++) {
      items.add(i);
    }
    mediaUrl =
        'https://cdn-aws9.spicychiliti.com/hls/od/1100/1/1.m3u8?Expires=1758895602&Signature=R6oJtb2j2oALUH21~-pqQazz33dJvCkbJYWuesdVLfQ-9Z-96HLgc3kwqvxkJHkZzBVnejsCRBJZq701pa5j2OJfSHpvaJbW1jHEtayRQaeP040ka6oXBLgu7ih34YNnn-JPtUrPg5K-QhApPt0TukI7lu2yCa2qdcnEJ-n9xo1reTE8Gwl1T5TPRZWYRy9sSGtfxCQ4FZj~CmN2ja2p90-cv7qWGwudkT0NoOPI0Ft1cmpFdjWPdm1IiXhlt0PxSXKZb4o13okwexp0Zo~DBX5aRZOW2bE4fOwh9wHnNka-6BJvaKU~fcr5BDjyxsBdy031nZAJ7bS9Mir9g4AyZg__&Key-Pair-Id=K38WH8GB1IPOGO';

    // 初始化: 播放器
    timer = Timer.periodic(Duration(seconds: 2), (timer) {
      timer.cancel();
      if (isDisposed) return;
      initMediaPlayer();
    });
    // initMediaPlayer();
  }

  @override
  void dispose() {
    isDisposed = true;
    timer?.cancel();
    timer = null;
    releaseVideoController(); // 釋放 VideoPlayerController
    super.dispose();
  }

  // 初始化: 播放器
  void initMediaPlayer() {
    print('初始化播放器: 開始');

    // 釋放 VideoPlayerController
    if (didInitPlayer) {
      releaseVideoController();
    }

    // 初始化 VideoPlayerController
    var url = Uri.parse(mediaUrl);
    videoPlayerController = VideoPlayerController.networkUrl(url)
      ..initialize().then((_) {
        // 防呆: 畫面已關閉
        if (isDisposed) return;

        //
        didInitPlayer = true;

        // 通知更新，用於展示第一禎
        notifyListeners();

        //
        videoPlayerController?.play();
        videoPlayerController?.setLooping(true);
        videoPlayerController?.addListener(listenVideoPlayerController);

        //
        print('初始化播放器: 完畢');
      });
  }

  // 釋放 VideoPlayerController
  void releaseVideoController() {
    videoPlayerController?.pause();
    videoPlayerController?.removeListener(listenVideoPlayerController);
    videoPlayerController?.dispose();
    videoPlayerController = null;
  }

  // 監聽: 播放器
  void listenVideoPlayerController() {
    // 防呆
    if (videoPlayerController == null) return;

    //
    // print(videoPlayerController!.value.position);
    // print(videoPlayerController!.value.duration);

    // VideoPlayerValue value = videoPlayerController!.value;

    // 播放完畢
    // if (value.position == value.duration) {
    //   print('播放完畢');
    // }

    notifyListeners();
  }

  //
  // void listenerAnimation() {
  //   notifyListeners();
  // }

  // 已換頁
  void didChangedPage(int value) {
    currentIndex = value;
    notifyListeners();

    // 重置播放進度
    releaseVideoController();
    initMediaPlayer();
  }

  // 已開始拖動進度條
  void didStartDrag() {
    videoPlayerController?.pause();
  }

  // 已結束拖動進度條
  void didFinishedDrag(int seconds) {
    var duration = Duration(seconds: seconds);
    videoPlayerController?.seekTo(duration).then((_) {
      videoPlayerController?.play();
    });
  }

  //
  void didPressedPause() {
    videoPlayerController?.pause();
  }

  //
  void didPressedPlay() {
    videoPlayerController?.play();
  }

  //
  void didPressedDetail() {
    //
  }
}
