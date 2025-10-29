import 'dart:async';
import 'dart:math';

import 'package:dashflix/apis/api_interface.dart';
import 'package:dashflix/manager/ad_manager.dart';
import 'package:dashflix/models/media_chapter_model.dart';
import 'package:dashflix/models/media_detail_model.dart';
import 'package:dashflix/models/user_provider.dart';
import 'package:dashflix/root/short/dialog/episodes_dialog.dart';
import 'package:dashflix/root/short/dialog/media_detail_dialog.dart';
import 'package:dashflix/root/short/dialog/unlock_chapter_dialog.dart';
import 'package:dashflix/root/short/media_detail/media_detail_page.dart';
import 'package:dashflix/root/store/store_page.dart';
import 'package:dashflix/root/store/store_provider.dart';
import 'package:dashflix/utils/extension/string.dart';
import 'package:dashflix/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:video_player/video_player.dart';

class MediaDetailProvider extends ChangeNotifier {
  int theaterId = 0; // 影集 ID

  //
  PageController pageController = PageController();
  late SharedPreferences prefs;
  BuildContext? context;

  // 視頻詳情
  MediaDetailModel item = MediaDetailModel();

  // 視頻章節
  List<MediaChapterModel> get chapters => item.chapter_list;
  MediaChapterModel get currentChapter => item.chapter_list[currentIndex];
  int currentIndex = 0; // 章節索引

  // 動畫相關
  late Animation<double> visAnimation;
  late AnimationController visController;
  Timer? timer;

  // 播放器相關
  bool isPreparing = true; // 準備中
  bool didInitPlayer = false; // 是否已初始化播放器
  late VideoPlayerController? videoPlayerController;
  bool isDisposed = false;
  bool isLoading = true; // 是否加載中

  // 是否暫停播放
  bool get isPause => didInitPlayer
      ? !(videoPlayerController?.value.isPlaying ?? false)
      : false;

  // 是否勾選: 自動解鎖下一集
  bool isAutoUnlockNextChapter = true;
  String isAutoUnlockNextChapterKey(int id) =>
      'KEY_AUTO_UNLOCK_NEXT_CHAPTER_$id';
  int watchAdUnlockCount = 0; // 觀看廣告可解鎖的章節數, 不同劇集有不同設置

  bool isDragProgressBar = false; // 正在拖動進度條

  // 廣告相關
  int adIndex = 0;
  InterstitialAd? ad;

  // theaterId: 影集 ID
  // initialIndex: 加載完成後要播放的章節索引
  MediaDetailProvider({required int theaterId, int initialIndex = 0}) {
    this.theaterId = theaterId;
    // this.theaterId = 1030;

    // 本地加載: 是否自動解鎖下一集
    loadLocal(theaterId);

    // 獲取: 視頻詳情
    loadData(theaterId, max(0, initialIndex - 1));
  }

  @override
  void dispose() {
    isDisposed = true;
    timer?.cancel();
    timer = null;
    ad?.dispose();
    ad = null;
    releaseVideoController(); // 釋放 VideoPlayerController
    super.dispose();
  }

  // 本地加載: 是否自動解鎖下一集
  void loadLocal(int id) async {
    prefs = await SharedPreferences.getInstance();

    // 預設自動解鎖下一個章節
    String key = isAutoUnlockNextChapterKey(id);
    isAutoUnlockNextChapter = prefs.getBool(key) ?? true;
  }

  // 設置 BuildContext
  void setBuildContext(BuildContext context) {
    if (this.context == null || this.context != context) {
      this.context = context;
    }
  }

  @EliteAnnotation('動畫相關 開始')
  // 初始化: 動畫( 由 MediaDetailPage 調用 )
  void initAnimation(MediaDetailPageState state) {
    visController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: state,
    );
    visAnimation = Tween<double>(begin: 1, end: 0).animate(visController)
      ..addListener(listenerAnimation);
  }

  // 自動控制隱藏或展示控制層
  void autoControl() {
    print('autoControl');
    visController.value >= 1.0 ? showControl() : hideControl();
  }

  // 延遲 N 秒後隱藏
  void autoHideControl({int seconds = 3}) {
    print('autoHideControl');
    timer?.cancel();
    timer = Timer.periodic(Duration(seconds: seconds), (_) {
      timer?.cancel();
      hideControl();
    });
  }

  // 取消自動隱藏控制層
  void stopAutoHideControl() {
    print('stopAutoHideControl');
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
    notifyListeners();
  }

  // 點擊: 返回回按鈕
  void didPressedBack() {
    if (visController.value >= 1.0) {
      showControl();
    } else {
      // if (didInitPlayer && videoPlayerController != null) {
      //   api.addWatchRecord(
      //     theaterID: currentChapter.theater_id,
      //     chapterID: currentChapter.chapter_id,
      //     duration: videoPlayerController!.value.position.inSeconds,
      //     sourceType: '1',
      //   );
      // }
      Get.back();
    }
  }

  // 點擊: 控制層(任意位置)
  void didPressedControlView(BuildContext context) {
    print('didPressedControlView');
    // 1. 播放器尚未初始化
    // 2. 未解鎖的章節
    // 3. 視頻暫停播放 => 繼續播放
    // 4. 控制層未展示中 => 展示控制層
    // 5. 控制層展示中 => 暫停視頻
    // 6. 隱藏控制層

    // //
    // print(currentChapter.is_unlock);
    // print(currentChapter.is_ad_unlock);

    //
    if (!didInitPlayer) {
      print('1. 播放器尚未初始化');
      autoControl();
    } else if (currentChapter.is_unlock == 0) {
      print('2. 未解鎖的章節');
      showUnlockDialog(context);
    } else if (isPause) {
      print('3. 視頻暫停播放 => 繼續播放');
      didPressedPlay();
      autoHideControl();
    } else if (visController.isForwardOrCompleted) {
      print('4. 控制層未展示中 => 展示控制層');
      showControl();
    } else if (visController.value == 0.0) {
      print('5. 控制層展示中 => 暫停視頻');
      didPressedPause();
    } else {
      print('6. 隱藏控制層');
      hideControl();
    }
  }

  // 點擊: 劇集列表
  void didPressedList(BuildContext context) {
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
          item,
          item.chapter_list,
          currentIndex: currentIndex,
          didPressedAt: (index) {
            pageController.jumpToPage(index);
            // notifyListeners();
            // didChangedPage(index, context);
          },
        );
      },
    ).then((_) {
      autoHideControl();
    });
  }

  // 獲取: 視頻詳情
  void loadData(int theaterId, int initialIndex) async {
    // 獲取相關數據，由上而下分別為
    // 獲取: 視頻詳情
    // 獲取: 視頻章節列表
    // 獲取: 觀看廣告可解鎖的章節數
    SmartDialog.showLoading();
    item = await api.loadMediaDetail(theaterId);
    item.chapter_list = await api.loadMediaChapter(item.theater_id);
    watchAdUnlockCount = await api.loadWatchAdUnlockCount(theaterId);
    SmartDialog.dismiss();
    notifyListeners();

    // 跳轉到指定章節
    if (initialIndex != 0) {
      pageController.jumpToPage(initialIndex);
    }

    // 已解鎖的章節才進行播放
    if (item.chapter_list.isNotEmpty && currentChapter.is_unlock == 1) {
      initMediaPlayer();
    }
  }

  // 初始化: 播放器
  @EliteAnnotation('播放器相關')
  void initMediaPlayer() {
    print('初始化播放器: 開始');

    // 釋放 VideoPlayerController
    if (didInitPlayer) {
      releaseVideoController();
    }

    // 初始化 VideoPlayerController
    String url = item.chapter_list[currentIndex].video_hls_url;

    // 防呆: 播放地址為空
    if (url.isEmpty) {
      Fluttertoast.showToast(msg: '视频播放失败，应该提示什么信息');
      return;
    }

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

        //
        videoPlayerController?.play();
        videoPlayerController?.setLooping(true);
        videoPlayerController?.addListener(listenVideoPlayerController);

        //
        print('初始化播放器: 完畢');
        notifyListeners();
        autoHideControl();
      });
  }

  // 釋放 VideoPlayerController
  void releaseVideoController() {
    if (!didInitPlayer) return;

    // 新增: 觀影紀錄
    if (videoPlayerController != null &&
        videoPlayerController!.value.position.inSeconds > 0) {
      api.addWatchRecord(
        theaterID: currentChapter.theater_id,
        chapterID: currentChapter.chapter_id,
        chapterTitle: item.theater_name,
        duration: videoPlayerController!.value.position.inSeconds,
        sourceType: '1',
        keyWords: item.key_words.random(16),
        coverImg: item.cover_img,
        lastChapter: item.last_chapter,
        currentChapter: currentIndex,
        theaterName: item.theater_name,
      );
    }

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

  @EliteAnnotation('點擊事件、操作行為')
  // 已換頁
  void didChangedPage(int index, BuildContext context) {
    print('didChangedPage $index');

    bool isNext = index > currentIndex;
    bool isCurrentChapterLock = currentChapter.is_unlock == 0;

    // 如果當前已經是付費解鎖的章節，且用戶繼續往後滾動的時候，返回到第一個待解鎖的章節
    if (isNext && isCurrentChapterLock) {
      print('回退');
      pageController.jumpToPage(currentIndex);
      return;
    }

    releaseVideoController();

    // print(currentChapter.is_unlock);
    // print(currentChapter.is_ad_unlock);

    // 展示控制層
    showControl();

    // 更新索引
    currentIndex = index;
    notifyListeners();

    // return;

    //
    // releaseVideoController();

    // 免費觀看
    if (currentChapter.is_unlock == 1) {
      print('開始播放');
      initMediaPlayer();
      return;
    }

    print(currentChapter.is_unlock);
    // print(currentChapter.is_ad_unlock);
    print('付費解鎖？');
    // return;

    // 付費或解鎖觀看
    showUnlockDialog(context);
  }

  // 顯示: 解鎖彈窗
  void showUnlockDialog(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) {
        return StatefulBuilder(
          builder: (BuildContext context, setState) {
            return UnlockChapterDialog(
              currentChapter,
              index: currentIndex + 1,
              isAutoUnlockNextChapter: isAutoUnlockNextChapter,
              watchAdUnlockCount: watchAdUnlockCount,
              didPressedUnlock: () => didPressedUnlockChapter(context),
              didPressedWatchAd: () async {
                didPressedWatchAd();
                Get.back();
              },
              didChancedAutoUnlockStatus: (isSelected) {
                didChancedAutoUnlockStatus(isSelected);
                setState(() {});
              },
            );
          },
        );
      },
    ).then((_) {
      showControl();
      autoHideControl();
    });
  }

  // 點擊: 解鎖章節
  void didPressedUnlockChapter(BuildContext context) async {
    var readUserProvider = context.read<UserProvider>();

    // 持有的 Bonus 是否可用於解鎖該章節
    // 是: 調用接口進行扣款
    // 否: 跳轉到充值頁
    if (readUserProvider.bonus >= item.price) {
      SmartDialog.showLoading();
      var isSuccessed = await api.doPaymentUnlockChapter(
        chapter_id: currentChapter.chapter_id,
        theater_id: currentChapter.theater_id,
      );
      SmartDialog.dismiss();

      //
      if (!isSuccessed) {
        Fluttertoast.showToast(msg: '解锁失败，请稍后再试！');
        return;
      }

      //
      currentChapter.is_unlock = 1;
      doCollect(isCollect: true, isSilentMode: true); // 靜默執行: 收藏劇集
      Get.back();
      initMediaPlayer();
    } else {
      Get.to(
        ChangeNotifierProvider.value(
          value: StoreProvider(showBack: true),
          child: StorePage(),
        ),
      );
    }
  }

  // 點擊: 觀看廣告解鎖
  void didPressedWatchAd() async {
    print('didPressedWatchAd');

    googleAdManager.launch(
      didWatchedAd: () async {
        SmartDialog.showLoading();
        var isSuccessed = await api.doWatchAdUnlockChapter(
          theater_id: currentChapter.theater_id,
          chapter_id: currentChapter.chapter_id,
        );
        SmartDialog.dismiss();

        //
        if (isSuccessed) {
          // 本地更新狀態
          item.chapter_list[currentIndex].is_unlock = 1;
          doCollect(isCollect: true, isSilentMode: true); // 靜默執行: 收藏劇集
          Get.back();
        } else {
          //
        }
      },
      didFailedPlayAd: () {
        //
      },
    );
  }

  // 執行: 收藏劇集
  Future doCollect({
    required bool isCollect,
    required bool isSilentMode,
  }) async {
    if (isSilentMode) SmartDialog.showLoading();
    await api.doCollect(
      isCollect,
      theater_id: currentChapter.theater_id,
      chapter_id: currentChapter.chapter_id,
      chapterTitle: item.theater_name,
      auto_unlock: isAutoUnlockNextChapter,
      theaterName: item.theater_name,
      keyWords: item.key_words.random(16),
      currentChapter: currentIndex,
      lastChapter: item.last_chapter,
      coverImg: item.cover_img,
    );
    if (isSilentMode) SmartDialog.dismiss();
  }

  // 已改變: 自動解鎖下一級的狀態
  void didChancedAutoUnlockStatus(bool isSelected) {
    isAutoUnlockNextChapter = !isAutoUnlockNextChapter;

    // 用戶設置跟隨影集
    prefs.setBool(
      isAutoUnlockNextChapterKey(theaterId),
      isAutoUnlockNextChapter,
    );
  }

  @EliteAnnotation('進度條行為相關 開始')
  // 已開始拖動進度條
  void didStartDrag() {
    isDragProgressBar = true;
    videoPlayerController?.pause();
  }

  // 已結束拖動進度條
  void didFinishedDrag(int seconds) {
    var duration = Duration(seconds: seconds);
    videoPlayerController?.seekTo(duration).then((_) {
      isDragProgressBar = false;
      videoPlayerController?.play();
    });
  }

  // 點擊暫停
  void didPressedPause() {
    videoPlayerController?.pause();
  }

  // 點擊播放
  void didPressedPlay() {
    videoPlayerController?.play();
  }

  @EliteAnnotation('右側、下方操作項相關')
  // 點擊: 收藏/取消收藏
  void didPressedCollect(BuildContext context) async {
    // 防呆: 控制層未展示
    if (visController.value >= 1.0) {
      showControl();
      return;
    }

    //
    bool isCollected = item.is_collect == 1;
    await doCollect(isCollect: !isCollected, isSilentMode: false);

    if (context.mounted) {
      String msg = !isCollected
          ? local(context).add_to_favorites
          : local(context).unfavorite;
      Fluttertoast.showToast(msg: msg);
    }

    //
    item.is_collect = isCollected ? 0 : 1;
    notifyListeners();
  }

  // 點擊: 影集訊息
  void didPressedDetail(BuildContext context) {
    print('didPressedDetail');
    // 防呆: 控制層在隱藏狀態下被點擊
    if (visController.value >= 1.0) {
      showControl();
      return;
    }

    if (didInitPlayer) {
      videoPlayerController?.pause();
    }

    // 正常流程
    // stopAutoHideControl();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) {
        return MediaDetailDialog(
          item,
          statusBarHeight: MediaQuery.of(context).padding.top,
        );
      },
    ).then((_) {
      // autoHideControl();
      videoPlayerController?.play();
    });
  }
}

class EliteAnnotation {
  final String message;
  const EliteAnnotation(this.message);
}
