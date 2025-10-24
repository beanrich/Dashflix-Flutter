import 'dart:io';

import 'package:dashflix/manager/news_manager.dart';
import 'package:dashflix/models/advertisement/google_ad_config_model.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

var googleAdManager = GoogleAdManager();

class GoogleAdManager {
  Function()? didWatchedAd;

  int adIndex = 0;
  InterstitialAd? ad;

  // 播放廣告
  void launch({Function()? didWatchedAd, Function()? didFailedPlayAd}) async {
    //
    if (adIndex > firebaseAdvertisements.ad_list.length) {
      adIndex = 0;
    }

    //
    GoogleAdConfigModel item = firebaseAdvertisements.ad_list[++adIndex];
    String adid = Platform.isIOS ? item.ad_id_ios : item.ad_id_android;

    // 加載廣告
    await _loadGoogleAdvertisement(
      adid,
      didWatchedAd: didWatchedAd,
      didFailedPlayAd: didFailedPlayAd,
    );
  }

  // 載入: 谷歌廣告
  Future _loadGoogleAdvertisement(
    String adid, {
    Function()? didWatchedAd,
    Function()? didFailedPlayAd,
  }) async {
    SmartDialog.showLoading();
    return await InterstitialAd.load(
      adUnitId: adid,
      request: AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (InterstitialAd ad) async {
          SmartDialog.dismiss();
          return await _playGoogleAdvertisement(
            ad,
            didWatchedAd: didWatchedAd,
            didFailedPlayAd: didFailedPlayAd,
          );
        },
        onAdFailedToLoad: (LoadAdError error) {
          SmartDialog.dismiss();
          // Fluttertoast.showToast(msg: local(context).ad_tip1);
          print('廣告載入失敗: $error');
          didFailedPlayAd;
        },
      ),
    );
  }

  // 播放: 谷歌廣告
  Future _playGoogleAdvertisement(
    InterstitialAd ad, {
    Function()? didWatchedAd,
    Function()? didFailedPlayAd,
  }) async {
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
        if (didWatchedAd != null) didWatchedAd();
        //
        // SmartDialog.showLoading();
        // var isSuccessed = await api.doWatchAdUnlockChapter(
        //   theater_id: currentChapter.theater_id,
        //   chapter_id: currentChapter.chapter_id,
        // );
        // SmartDialog.dismiss();

        // //
        // if (isSuccessed) {
        //   item.chapter_list[currentIndex].is_unlock = false;
        //   silentDoCollect(); // 靜默執行: 收藏劇集
        //   Get.back();
        //   // initMediaPlayer();
        // } else {
        //   //
        // }
      },
      onAdFailedToShowFullScreenContent: (InterstitialAd ad, AdError error) {
        ad.dispose();
        if (didFailedPlayAd != null) didFailedPlayAd();
      },
    );

    await ad.show();
  }
}
