import 'dart:async';
import 'dart:math';

import 'package:dashflix/apis/api_interface.dart';
import 'package:dashflix/models/media_chapter_model.dart';
import 'package:dashflix/models/media_detail_model.dart';
import 'package:dashflix/root/short/dialog/media_detail_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:video_player/video_player.dart';

class MediaDetailProvider extends ChangeNotifier {
  int theaterId = 0;

  // 數據相關
  // List<int> items = [];
  // String mediaUrl = '';
  // 視頻詳情
  MediaDetailModel item = MediaDetailModel();
  // 視頻章節
  List<MediaChapterModel> get chapters => item.chapter_list;
  MediaChapterModel get currentChapter => item.chapter_list[currentIndex];
  // bool isCollect = false;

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
  var random = Random();

  // 頁面索引
  int currentIndex = 0;

  //
  MediaDetailProvider({int? theaterId}) {
    theaterId = 1020;
    if (theaterId != null) {
      this.theaterId = theaterId;
      loadData(theaterId);
    } else {
      item = MediaDetailModel();

      var chapter = MediaChapterModel();
      chapter.video_hls_url =
          'https://cdn-aws9.spicychiliti.com/hls/od/1100/1/1.m3u8?Expires=1758895602&Signature=R6oJtb2j2oALUH21~-pqQazz33dJvCkbJYWuesdVLfQ-9Z-96HLgc3kwqvxkJHkZzBVnejsCRBJZq701pa5j2OJfSHpvaJbW1jHEtayRQaeP040ka6oXBLgu7ih34YNnn-JPtUrPg5K-QhApPt0TukI7lu2yCa2qdcnEJ-n9xo1reTE8Gwl1T5TPRZWYRy9sSGtfxCQ4FZj~CmN2ja2p90-cv7qWGwudkT0NoOPI0Ft1cmpFdjWPdm1IiXhlt0PxSXKZb4o13okwexp0Zo~DBX5aRZOW2bE4fOwh9wHnNka-6BJvaKU~fcr5BDjyxsBdy031nZAJ7bS9Mir9g4AyZg__&Key-Pair-Id=K38WH8GB1IPOGO';
      item.chapter_list.add(chapter);
    }
  }

  @override
  void dispose() {
    isDisposed = true;
    timer?.cancel();
    timer = null;
    releaseVideoController(); // 釋放 VideoPlayerController
    super.dispose();
  }

  // 獲取: 視頻詳情
  void loadData(int theaterId) async {
    // theater/theaterDetailNew
    SmartDialog.showLoading();
    item = await api.loadMediaDetail(theaterId.toString());
    SmartDialog.dismiss();
    notifyListeners();

    initMediaPlayer();
  }

  // 初始化: 播放器
  void initMediaPlayer() {
    return;
    print('初始化播放器: 開始');

    // 釋放 VideoPlayerController
    if (didInitPlayer) {
      releaseVideoController();
    }

    // 初始化 VideoPlayerController\
    String url = item.chapter_list.first.video_hls_url;
    print('即將播放: $url');
    Uri uri = Uri.parse(url);
    videoPlayerController = VideoPlayerController.networkUrl(uri)
      ..initialize().then((_) {
        // 防呆: 畫面已關閉
        if (isDisposed) return;

        //
        didInitPlayer = true;

        // 通知更新，用於展示第一禎
        notifyListeners();

        // 新增: 觀影紀錄
        // api.addWatchRecord(
        //   chapterID: '1',
        //   theaterID: theaterId.toString(),
        //   duration: '100',
        //   sourceType: '1',
        // );

        //
        videoPlayerController?.play();
        videoPlayerController?.setLooping(true);
        videoPlayerController?.addListener(listenVideoPlayerController);

        //
        print('初始化播放器: 完畢');
        notifyListeners();
      });
  }

  // 釋放 VideoPlayerController
  void releaseVideoController() {
    if (!didInitPlayer) return;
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

  // 點擊: 收藏/取消收藏
  void didPressedCollect() async {
    //

    SmartDialog.showLoading();
    await api.doCollect(
      item.is_collect == 0,
      chapter_id: '1',
      theater_id: '10001',
      auto_unlock: 'true',
    );
    SmartDialog.dismiss();

    //
    item.is_collect = 1;
    notifyListeners();
  }

  // 點擊: 影集訊息
  void didPressedDetail(BuildContext context) {
    // 防呆: 控制層在隱藏狀態下被點擊
    // if (visController.value >= 1.0) {
    //   showControl();
    //   return;
    // }

    videoPlayerController?.pause();

    // 正常流程
    // stopAutoHideControl();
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
      // autoHideControl();
      videoPlayerController?.play();
    });
  }
}
