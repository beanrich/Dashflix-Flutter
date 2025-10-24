import 'dart:async';

import 'package:dashflix/models/advertisement/advertisement_launch_model.dart';
import 'package:dashflix/root/home/home_provider.dart';
import 'package:dashflix/root/profile/profile_provider.dart';
import 'package:dashflix/root/reward/reward_provider.dart';
import 'package:dashflix/root/root_page.dart';
import 'package:dashflix/root/root_provider.dart';
import 'package:dashflix/root/short/media_provider.dart';
import 'package:dashflix/root/store/store_provider.dart';
import 'package:dashflix/utils/digiplus_widgets/digiplus_network_image.dart';
import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:dashflix/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/route_manager.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

class LaunchPage extends StatefulWidget {
  final LaunchAdvertisementModel item;

  const LaunchPage(this.item, {super.key});

  @override
  LaunchState createState() => LaunchState();
}

class LaunchState extends State<LaunchPage> {
  late LaunchAdvertisementLanguageConfigModel item;
  Timer? timer;
  int seconds = 5;

  @override
  void initState() {
    super.initState();

    if (isSC) {
      item = widget.item.variants.CN;
    } else if (isTC) {
      item = widget.item.variants.TC;
    } else {
      item = widget.item.variants.EN;
    }

    // 開始到計時
    countdown(widget.item.dismiss_after);
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  // 到計時
  void countdown(int value) {
    seconds = value;
    timer = Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {
        seconds -= 1;

        if (seconds <= 0) {
          timer.cancel();
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // 全屏廣告
        Positioned.fill(
          child: GestureDetector(
            onTap: () => didPressedAdvertisement(context),
            child: DigiplusNetworkImage(item.image_url),
          ),
        ),

        // 關閉按鈕
        Positioned(
          top: MediaQuery.of(context).padding.top + 18,
          right: 20,
          child: GestureDetector(
            onTap: () => didPressedClose(),
            child: Container(
              height: 36,
              padding: EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: Color(0x1F0043A6),
                borderRadius: BorderRadius.circular(18),
              ),
              alignment: Alignment.center,
              child: seconds > 0
                  ? Text(local(context).seconds(seconds), style: inter400_14)
                  : Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(local(context).close, style: inter400_14),
                        4.widthSpace(),
                        Icon(Icons.close, size: 14, color: Colors.white),
                      ],
                    ),
            ),
          ),
        ),
      ],
    );
  }

  // 點擊: 廣告
  void didPressedAdvertisement(BuildContext context) async {
    String url = item.target_url;
    Uri uri = url.startsWith('http://') || url.startsWith('https://')
        ? Uri.parse(url)
        : Uri.http(url);

    //
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      if (context.mounted) {
        String text = local(context).incorrect_link(url);
        Fluttertoast.showToast(msg: text);
        print(text);
      }
    }
  }

  // 點擊: 關閉
  void didPressedClose() {
    if (seconds > 0) return;

    Get.offAll(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => RootProvider()),
          ChangeNotifierProvider(create: (_) => HomeProvider()),
          ChangeNotifierProvider(create: (_) => MediaProvider()),
          ChangeNotifierProvider(create: (_) => RewardProvider()),
          ChangeNotifierProvider(create: (_) => StoreProvider()),
          ChangeNotifierProvider(create: (_) => ProfileProvider()),
        ],
        child: RootPage(),
      ),
    );
  }
}
