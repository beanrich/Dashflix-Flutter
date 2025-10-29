import 'dart:math';

import 'package:dashflix/apis/api_interface.dart';
import 'package:dashflix/models/media_chapter_model.dart';
import 'package:dashflix/models/media_detail_model.dart';
import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:dashflix/utils/utils.dart';
import 'package:dashflix/utils/widgets/size_32_button.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/route_manager.dart';

class EpisodesDialog extends StatefulWidget {
  final MediaDetailModel item;
  final List<MediaChapterModel> items; // 劇集數據
  final int currentIndex; // 當前集數索引
  final int pageSize; // 每頁展示的劇集數量, 預設 30
  final Function(int index)? didPressedAt;

  const EpisodesDialog(
    this.item,
    this.items, {
    super.key,
    this.currentIndex = 0,
    this.pageSize = 30,
    this.didPressedAt,
  });

  @override
  EpisodesDialogState createState() => EpisodesDialogState();
}

class EpisodesDialogState extends State<EpisodesDialog> {
  MediaDetailModel get item => widget.item;

  int currentIndex = 0;
  int lockIndex = 15;
  int pageIndex = 0; // 頁面索引
  int pageSize = 0; // 每頁展示的劇集數量, 等同於 widget.pageSize

  @override
  void initState() {
    super.initState();

    currentIndex = widget.currentIndex;
    pageIndex = (currentIndex / widget.pageSize).floor();
    pageSize = widget.pageSize;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Color(0xFF1C1D21),
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 右上關閉按鈕
          initNavigationBar(),

          // 劇集名稱
          Container(
            padding: EdgeInsets.symmetric(horizontal: 18),
            child: Text(
              widget.item.theater_name,
              style: inter500_18,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),

          // 分頁
          initSerialView(),

          // 分頁對應的集數
          initEpisodesView(),
          20.heightSpace(),
        ],
      ),
    );
  }

  //
  Widget initNavigationBar() {
    return Container(
      height: 44,
      padding: EdgeInsets.symmetric(horizontal: 18),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Size32Button(
            assets: 'assets/images/utils/icon_close.png',
            onTap: () => Get.back(),
          ),
        ],
      ),
    );
  }

  //
  Widget initSerialView() {
    List<Widget> widgets = [];
    int loopCount = (widget.items.length / pageSize).ceil();

    for (var i = 0; i < loopCount; i += 1) {
      // 分隔線
      if (widgets.isNotEmpty) {
        widgets.add(
          Center(child: Container(width: 1, height: 16, color: Colors.white)),
        );
      }

      int minValue = i * pageSize + 1;
      int maxValue = min(i * pageSize + pageSize, widget.items.length);

      // 分頁標題
      widgets.add(
        initSerialViewCell(
          i,
          '$minValue-$maxValue',
          isSelected: i == pageIndex,
        ),
      );
    }

    return SizedBox(
      height: 52,
      child: ListView(scrollDirection: Axis.horizontal, children: widgets),
    );
  }

  Widget initSerialViewCell(
    int pageIndex,
    String title, {
    required bool isSelected,
  }) {
    return GestureDetector(
      onTap: () {
        if (this.pageIndex == pageIndex) return;

        setState(() {
          this.pageIndex = pageIndex;
        });
      },
      child: Container(
        height: 52,
        padding: EdgeInsets.symmetric(horizontal: 16),
        color: Colors.transparent,
        alignment: Alignment.center,
        child: Text(
          title,
          style: interStyle(
            w400,
            14,
            color: Color(isSelected ? 0xFF0BE1AF : 0xFFFFFFFF),
          ),
        ),
      ),
    );
  }

  // 分頁對應的集數
  Widget initEpisodesView() {
    int itemCount = min(pageSize, widget.items.length - pageIndex * pageSize);

    //
    double screenWidth = MediaQuery.of(context).size.width - 2 * 18;
    double itemWidth = (screenWidth - 5.0 * 8.0) / 6.0;
    double itemHeight = itemWidth / 1.2;
    double totalHeight = 5.0 * itemHeight + 4.0 * 8.0;

    //
    return SizedBox(
      height: widget.items.length > pageSize ? totalHeight : null,
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 6,
          mainAxisSpacing: 8.0,
          crossAxisSpacing: 8.0,
          childAspectRatio: 1.2,
        ),
        padding: EdgeInsets.symmetric(horizontal: 18),
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemCount: itemCount,
        itemBuilder: (context, index) {
          int mediaIndex = pageIndex * pageSize + index;

          return initCell(
            mediaIndex,
            widget.items[mediaIndex],
            context,
            // isViewed: mediaIndex < currentIndex,
            // isLock: mediaIndex >= lockIndex,
          );
        },
      ),
    );
  }

  Widget initCell(int index, MediaChapterModel item, BuildContext context) {
    bool isLock = item.is_unlock == 0; // || item.is_ad_unlock == 0;
    bool isViewed = index < widget.currentIndex; // 已看過
    // isLock = false;

    return GestureDetector(
      onTap: () {
        // 防呆: 點擊未解鎖的
        if (isLock) {
          Fluttertoast.showToast(msg: local(context).unlock_tip);
          return;
        }

        // 點擊: 章節
        didPressed(index);
      },
      child: Stack(
        children: [
          Opacity(
            opacity: isViewed || isLock ? 0.5 : 1.0,
            child: Container(
              height: 41,
              decoration: BoxDecoration(
                border: Border.all(color: Color(0xFF0BE1AF), width: 1),
                borderRadius: BorderRadius.circular(8),
              ),
              alignment: Alignment.center,
              child: index == currentIndex
                  ? Container(
                      width: 18,
                      height: 18,
                      decoration: BoxDecoration(
                        border: BoxBorder.all(
                          color: Color(0xFF0BE1AF),
                          width: 1,
                        ),
                        borderRadius: BorderRadius.circular(9),
                      ),
                    )
                  : Text((index + 1).toString(), style: inter700_18),
            ),
          ),

          // 未解鎖的劇集
          if (isLock)
            Center(child: Image.asset('assets/images/utils/icon_lock.png')),
        ],
      ),
    );
  }

  // 點擊: 章節
  void didPressed(int index) {
    //
    setState(() {
      currentIndex = index;
    });

    // 回調
    if (widget.didPressedAt != null) {
      widget.didPressedAt!(index);
    }

    // 關閉彈窗
    Get.back();
  }
}
