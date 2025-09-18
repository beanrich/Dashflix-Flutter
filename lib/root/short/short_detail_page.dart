import 'package:cached_network_image/cached_network_image.dart';
import 'package:dashflix/root/short/dialog/drama_detail_dialog.dart';
import 'package:dashflix/root/short/dialog/episodes_dialog.dart';
import 'package:dashflix/root/short/dialog/unlock_drama_dialog.dart';
import 'package:dashflix/utils/digiplus_widgets/navigation_bar.dart';
import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class ShortDetailPage extends StatefulWidget {
  const ShortDetailPage({super.key});

  @override
  ShortDetailPageState createState() => ShortDetailPageState();
}

class ShortDetailPageState extends State<ShortDetailPage> {
  int currentIndex = 0;
  bool isPlaying = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
              print(value);
              setState(() {
                // isPlaying = true;
                currentIndex = value;
              });
            },
          ),

          // 頂部導航
          Positioned(
            left: 12,
            child: DigiPlusNavigationBar('EP 1/256', showBack: true),
          ),
        ],
      ),
    );
  }

  //
  Widget initCell(int index) {
    return Stack(
      children: [
        // 視頻封面
        Positioned.fill(
          child: CachedNetworkImage(
            imageUrl:
                'https://img.girlstalk.cc/images/media/2017/01/GAKYqMcp.jpg',
            fit: BoxFit.cover,
          ),
        ),

        // 中間: 播放狀態
        Positioned.fill(child: initControlView()),

        // 右側: 觀影數、影集清單
        Positioned(right: 18, bottom: 160, child: initRightView(context)),

        // 底部: 劇集訊息和播放進度
        Positioned(bottom: 40, left: 0, right: 0, child: initBottonView()),
      ],
    );
  }

  // 右側: 觀影數、影集清單
  Widget initRightView(BuildContext context) {
    List<int> items = [];
    for (var i = 0; i < 10; i++) {
      items.add(i);
    }

    return Column(
      children: [
        // 收藏數
        initRightViewCell(
          'icon_save_48',
          '12.6k',
          onTap: () {
            showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              backgroundColor: Colors.transparent,
              builder: (_) {
                return DramaDetailDialog(
                  statusBarHeight: MediaQuery.of(context).padding.top,
                );
              },
            );
          },
        ),
        17.heightSpace(),
        // 影集列表
        initRightViewCell(
          'icon_episodes_48',
          'Episodes',
          onTap: () {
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
            );
          },
        ),

        // 測試
        17.heightSpace(),
        initRightViewCell(
          'icon_save_48',
          '解鎖彈窗',
          onTap: () {
            showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              backgroundColor: Colors.transparent,
              builder: (_) {
                return UnlockDramaDialog(
                  // statusBarHeight: MediaQuery.of(context).padding.top,
                );
              },
            );
          },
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
    return Container(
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
          18.heightSpace(),

          // 播放訊息和進度條
          initPlayBarView(),
        ],
      ),
    );
  }

  // 播放訊息和進度條
  Widget initPlayBarView() {
    return Container(
      height: 32,
      child: Row(
        children: [
          // 當前進度
          Text('00:30', style: inter300_12),
          10.widthSpace(),

          // 進度條
          Expanded(
            child: Container(
              height: 32,
              child: Stack(
                children: [
                  // 進度條的底
                  Positioned.fill(
                    child: Center(
                      child: Container(
                        height: 2,
                        // margin: EdgeInsets.only(top: 6),
                        decoration: BoxDecoration(
                          color: Colors.white.withAlpha(128),
                          borderRadius: BorderRadius.circular(1),
                        ),
                      ),
                    ),
                  ),

                  // 當前播放進度
                  Positioned(
                    left: 0,
                    top: 15,
                    child: Container(
                      width: 100,
                      height: 2,
                      decoration: BoxDecoration(
                        color: Color(0xFF0BE1AF),
                        borderRadius: BorderRadius.circular(1),
                      ),
                    ),
                  ),

                  // 小圓球
                  Positioned(
                    left: 80,
                    child: GestureDetector(
                      // onTap: () {
                      //   print(222);
                      // },
                      onHorizontalDragStart: (details) {
                        print('onHorizontalDragStart');
                      },
                      onHorizontalDragUpdate: (details) {
                        print('onHorizontalDragUpdate');
                      },
                      onHorizontalDragCancel: () {
                        print('onHorizontalDragCancel');
                      },
                      onHorizontalDragEnd: (details) {
                        print('onHorizontalDragEnd');
                      },
                      child: Container(
                        width: 32,
                        height: 32,
                        color: Colors.transparent,
                        alignment: Alignment.center,
                        child: Container(
                          width: 14,
                          height: 14,
                          decoration: BoxDecoration(
                            color: Color(0xFF0BE1AF),
                            borderRadius: BorderRadius.circular(7),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // 總片長
          10.widthSpace(),
          Text('02:35', style: inter300_12),
        ],
      ),
    );
  }

  // 中間: 繼續播放按鈕
  Widget initControlView() {
    return GestureDetector(
      onTap: () {
        if (isPlaying) {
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
}
