import 'dart:ui';

import 'package:dashflix/root/home/drama_cover.dart';
import 'package:dashflix/root/profile/sdfowo.dart';
import 'package:dashflix/utils/colors.dart';
import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/utils.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class DramaDetailDialog extends StatefulWidget {
  double statusBarHeight;

  DramaDetailDialog({super.key, required this.statusBarHeight});

  @override
  DramaDetailDialogState createState() => DramaDetailDialogState();
}

class DramaDetailDialogState extends State<DramaDetailDialog> {
  var refreshController = RefreshController();

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: widget.statusBarHeight + 48),

      decoration: BoxDecoration(
        color: COLOR_PRIMARY,
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      clipBehavior: Clip.hardEdge,
      child: Stack(
        children: [
          // 漸變背景
          BackgroundTopImage(),

          //
          Container(
            padding: EdgeInsets.only(top: 18, left: 18, right: 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 頂部: 影集訊息
                initHeaderView(),
                24.heightSpace(),

                //
                Text('More Like This', style: inter700_16),
                16.heightSpace(),

                // 影集列表
                Expanded(
                  child: SmartRefresher(
                    controller: refreshController,
                    onRefresh: onRefresh,
                    onLoading: onLoading,
                    // enablePullUp: true,
                    child: GridView.builder(
                      padding: EdgeInsets.zero,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 3,
                            mainAxisSpacing: 16.0,
                            crossAxisSpacing: 10.0,
                            childAspectRatio: 108.0 / 209.0,
                          ),
                      shrinkWrap: true,
                      itemCount: 10,
                      itemBuilder: (context, index) {
                        return initCell(index);
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),

          // 右上: 關閉按鈕
          Positioned(
            top: 12,
            right: 12,
            child: GestureDetector(
              onTap: () {
                Get.back();
              },
              child: Container(
                width: 32,
                height: 32,
                color: Colors.transparent,
                child: Image.asset('assets/images/utils/icon_close.png'),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 頂部: 影集訊息
  Widget initHeaderView() {
    return Column(
      children: [
        Row(
          children: [
            // 封面圖
            SizedBox(width: 108, height: 143, child: DramaCover(isHot: true)),
            16.widthSpace(),

            // 名稱與描述
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Thetwo Faces of the gingss ',
                  style: inter500_16,
                  maxLines: 2,
                ),
                12.heightSpace(),
                Text('Dramas on trend', style: inter400_12_50),
              ],
            ),
          ],
        ),

        //
        12.heightSpace(),
        Text(
          'You need to play 1 first and then 2 to win. There is no skill in this game, as long as you dare to bet Come and place and place your bets,Come to play 1 first and then 2 to win. There is no skill in this game, as long as you dare to bet Come and place and place your bets,Come and place your bets,Com…',
          style: inter400_12,
          maxLines: 5,
        ),
      ],
    );
  }

  //
  Widget initCell(int index) {
    return GestureDetector(
      onTap: () {
        print(index);
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AspectRatio(aspectRatio: 108.0 / 143.0, child: DramaCover()),
          8.heightSpace(),
          Text(
            'My Ex Begs me to love him again',
            style: inter500_12,
            maxLines: 2,
          ),
          4.heightSpace(),
          Text('Dramas on trend', style: inter400_12_50, maxLines: 1),
        ],
      ),
    );
  }

  //
  void onRefresh() {
    endRefresh();
  }

  void onLoading() {
    endRefresh();
  }

  void endRefresh() {
    if (refreshController.isRefresh) refreshController.refreshCompleted();
    if (refreshController.isLoading) refreshController.loadComplete();
  }
}
