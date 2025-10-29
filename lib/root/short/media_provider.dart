import 'package:dashflix/apis/api_interface.dart';
import 'package:dashflix/manager/app_cache.dart';
import 'package:dashflix/models/home_channel_column_model.dart';
import 'package:dashflix/models/media_chapter_model.dart';
import 'package:dashflix/root/root_provider.dart';
import 'package:dashflix/root/short/media_detail/media_detail_page.dart';
import 'package:dashflix/root/short/media_detail/media_detail_provider.dart';
import 'package:dashflix/utils/service.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/utils.dart';
import 'package:provider/provider.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:video_player/video_player.dart';

class MediaProvider extends ChangeNotifier {
  RefreshController refreshController = RefreshController();

  List<HomeChannelColumnModel> items = [];
  String mediaUrl = '';

  late VideoPlayerController? playerController;
  int pageIndex = 0;
  // List<MediaChapterModel> chapterItems = [];
  bool didInitPlayer = false;

  MediaProvider() {
    items = shortItems;

    // playFirstChapter(autoPlay: false);
  }

  Future loadData() async {
    var item = await api.loadShortMedias();
    items = item.first.columns;
    notifyListeners();
  }

  // 下拉刷新
  void onRefresh() {
    loadData();
    endRefresh();
  }

  // 上拉加載
  void onLoading() {
    endRefresh();
  }

  // 結束刷新
  void endRefresh() {
    if (refreshController.isRefresh) refreshController.refreshCompleted();
    if (refreshController.isLoading) refreshController.loadComplete();
  }

  // 已切換到當前分頁
  void didSwitchToCurrentTab() {
    print('load data');

    // playerController?.pause();
    // playerController?.play();
  }

  // 已切換到當前分頁
  void didSwitchedTab(int index) {
    print('load data');

    bool isCurrentTab = index == 1;

    if (isCurrentTab) {
      print('短劇觸發');
      if (didInitPlayer) {
        playerController?.play();
      } else {
        initMediaPlayer();
      }
    } else {
      print('短劇暫停');
      if (didInitPlayer) {
        playerController?.pause();
      }
    }
  }

  // 已改變頁面索引
  void didChangedPage(int index) async {
    print('didChangedPage');
    pageIndex = index;
    releaseVideoController();
    playFirstChapter();
    // initMediaPlayer();
  }

  // 播放第一個章節
  void playFirstChapter({bool autoPlay = true}) async {
    var item = items[pageIndex];

    if (item.chapters.isEmpty) {
      item.chapters = await api.loadMediaChapter(item.jump_info.theater_id);
    }

    print('初始化完畢: $autoPlay');

    // if (autoPlay) {

    // if (globalContext.mounted &&
    //     globalContext.read<RootProvider>().pageIndex == 1) {
    // initMediaPlayer();
    // }
  }

  // 初始化播放器
  void initMediaPlayer() {
    print('初始化播放器: 開始');

    // 釋放 VideoPlayerController
    if (didInitPlayer) {
      releaseVideoController();
    }

    // 防呆: 索引異常
    if (pageIndex >= items.length) return;

    // 初始化 VideoPlayerController
    String url = items[pageIndex].chapters[0].video_hls_url;

    // 防呆: 播放地址為空
    if (url.isEmpty) {
      Fluttertoast.showToast(msg: '视频播放失败，应该提示什么信息');
      return;
    }

    print('即將播放: $url');
    Uri uri = Uri.parse(url);
    playerController = VideoPlayerController.networkUrl(uri)
      ..initialize().then((_) {
        // 防呆: 畫面已關閉
        // if (isDisposed) return;

        //
        didInitPlayer = true;

        // 通知更新，用於展示第一禎
        notifyListeners();

        //
        playerController?.play();
        playerController?.setLooping(true);
        playerController?.addListener(listenVideoPlayerController);

        //
        print('初始化播放器: 完畢');
        notifyListeners();
        // autoHideControl();
      });
  }

  // 釋放 VideoPlayerController
  void releaseVideoController() {
    if (!didInitPlayer) return;

    didInitPlayer = false;
    playerController?.pause();
    playerController?.removeListener(listenVideoPlayerController);
    playerController?.dispose();
    playerController = null;
    notifyListeners();
  }

  // 監聽: 播放器
  void listenVideoPlayerController() {
    // 防呆
    if (playerController == null) return;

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

  // 點擊: 觀看全部劇集
  void didPressedWatchAll(HomeChannelColumnModel item) {
    playerController?.pause();
    Get.to(
      ChangeNotifierProvider(
        create: (context) =>
            MediaDetailProvider(theaterId: item.jump_info.theater_id),
        child: MediaDetailPage(),
      ),
    )?.then((_) {
      playerController?.play();
    });
  }
}
