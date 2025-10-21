import 'dart:async';
import 'dart:io';
import 'dart:math';

import 'package:dashflix/apis/api_interface.dart';
import 'package:dashflix/manager/news_manager.dart';
import 'package:dashflix/models/advertisement/google_ad_config_model.dart';
import 'package:dashflix/models/media_chapter_model.dart';
import 'package:dashflix/models/media_detail_model.dart';
import 'package:dashflix/models/user_provider.dart';
import 'package:dashflix/root/short/dialog/episodes_dialog.dart';
import 'package:dashflix/root/short/dialog/media_detail_dialog.dart';
import 'package:dashflix/root/short/dialog/unlock_chapter_dialog.dart';
import 'package:dashflix/root/short/media_detail/media_detail_page.dart';
import 'package:dashflix/root/store/store_page.dart';
import 'package:dashflix/root/store/store_provider.dart';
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
  // String adid = 'ca-app-pub-5858420570903193~7545389817';

  // theaterId: 影集 ID
  // initialIndex: 加載完成後要播放的章節索引
  MediaDetailProvider({int theaterId = 1041, int initialIndex = 0}) {
    this.theaterId = theaterId;

    // if (Platform.isIOS) {
    //   adid = 'ca-app-pub-5858420570903193~4497071564';
    // } else {
    //   adid = 'ca-app-pub-5858420570903193~7545389817';
    // }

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
      if (didInitPlayer && videoPlayerController != null) {
        api.addWatchRecord(
          chapterID: currentChapter.chapter_id,
          theaterID: currentChapter.theater_id,
          duration: videoPlayerController!.value.position.inSeconds,
          sourceType: '1',
        );
      }
      Get.back();
    }
  }

  // 點擊: 控制層(任意位置)
  void didPressedControlView(BuildContext context) {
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
    } else if (!currentChapter.is_unlock && !currentChapter.is_ad_unlock) {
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
          chapters,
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
    SmartDialog.showLoading();

    // 獲取: 視頻詳情
    item = await api.loadMediaDetail(theaterId.toString());

    // 獲取: 觀看廣告可解鎖的章節數
    watchAdUnlockCount = await api.loadWatchAdUnlockCount(theaterId);
    SmartDialog.dismiss();
    notifyListeners();

    // 跳轉到指定章節
    pageController.jumpToPage(initialIndex);
    // didChangedPage(initialIndex, context!);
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
    if (videoPlayerController != null) {
      api.addWatchRecord(
        chapterID: currentChapter.chapter_id,
        theaterID: currentChapter.theater_id,
        duration: videoPlayerController!.value.position.inSeconds,
        sourceType: '1',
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
    bool isCurrentChapterLock =
        !currentChapter.is_unlock && !currentChapter.is_ad_unlock;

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
    releaseVideoController();

    // 免費觀看
    if (currentChapter.is_unlock && !currentChapter.is_ad_unlock) {
      print('開始播放');
      initMediaPlayer();
      return;
    }

    print(currentChapter.is_unlock);
    print(currentChapter.is_ad_unlock);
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
                await didPressedWatchAd();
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
      await api.doPaymentUnlockChapter(
        chapter_id: currentChapter.chapter_id,
        theater_id: currentChapter.theater_id,
      );

      silentDoCollect(); // 靜默執行: 收藏劇集
      print('未完待續');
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
  Future didPressedWatchAd() async {
    print('didPressedWatchAd');

    //
    if (adIndex > firebaseAdvertisements.ad_list.length) {
      adIndex = 0;
    }

    //
    GoogleAdConfigModel item = firebaseAdvertisements.ad_list[++adIndex];
    String adid = Platform.isIOS ? item.ad_id_ios : item.ad_id_android;

    // 加載廣告
    await loadGoogleAdvertisement(adid);
  }

  // 靜默執行: 收藏劇集
  void silentDoCollect() {
    api.doCollect(
      true, // 收藏
      theater_id: currentChapter.theater_id,
      chapter_id: currentChapter.chapter_id,
      auto_unlock: isAutoUnlockNextChapter,
    );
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
  void didPressedCollect() async {
    // 防呆: 控制層未展示
    if (visController.value >= 1.0) {
      showControl();
      return;
    }

    //
    bool isCollected = item.is_collect == 1;

    //
    SmartDialog.showLoading();
    await api.doCollect(
      !isCollected,
      theater_id: theaterId,
      chapter_id: currentChapter.chapter_id,
      auto_unlock: isAutoUnlockNextChapter,
    );
    SmartDialog.dismiss();
    Fluttertoast.showToast(msg: !isCollected ? '收藏成功' : '取消收藏');

    //
    item.is_collect = isCollected ? 0 : 1;
    notifyListeners();
  }

  // 點擊: 影集訊息
  void didPressedDetail(BuildContext context) {
    // 防呆: 控制層在隱藏狀態下被點擊
    if (visController.value >= 1.0) {
      showControl();
      return;
    }

    videoPlayerController?.pause();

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

  // 載入: 谷歌廣告
  Future loadGoogleAdvertisement(String adid) async {
    SmartDialog.showLoading();
    await InterstitialAd.load(
      adUnitId: adid,
      request: AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (InterstitialAd ad) {
          SmartDialog.dismiss();
          playGoogleAdvertisement(ad);
        },
        onAdFailedToLoad: (LoadAdError error) {
          SmartDialog.dismiss();
          Fluttertoast.showToast(msg: local(context).ad_tip1);
          print('廣告載入失敗: $error');
        },
      ),
    );
  }

  // 播放: 谷歌廣告
  Future playGoogleAdvertisement(InterstitialAd ad) async {
    this.ad?.dispose();
    this.ad = null;
    this.ad = ad;

    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdShowedFullScreenContent: (InterstitialAd ad) {
        // Nothing
      },
      onAdDismissedFullScreenContent: (InterstitialAd ad) async {
        // 看完了
        ad.dispose();

        //
        SmartDialog.showLoading();
        var isSuccessed = await api.doWatchAdUnlockChapter(
          theater_id: currentChapter.theater_id,
          chapter_id: currentChapter.chapter_id,
        );
        SmartDialog.dismiss();

        //
        if (isSuccessed) {
          item.chapter_list[currentIndex].is_unlock = false;
          silentDoCollect(); // 靜默執行: 收藏劇集
          Get.back();
          // initMediaPlayer();
        } else {
          //
        }
      },
      onAdFailedToShowFullScreenContent: (InterstitialAd ad, AdError error) {
        ad.dispose();
      },
    );

    await ad.show();
  }
}

class EliteAnnotation {
  final String message;
  const EliteAnnotation(this.message);
}
