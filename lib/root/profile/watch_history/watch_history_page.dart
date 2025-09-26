import 'package:dashflix/root/profile/background_top_image.dart';
import 'package:dashflix/root/profile/watch_history/watch_history_provider.dart';
import 'package:dashflix/utils/digiplus_checkbox.dart';
import 'package:dashflix/utils/colors.dart';
import 'package:dashflix/utils/extension/double.dart';
import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:dashflix/utils/size_32_button.dart';
import 'package:dashflix/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class WatchHistoryPage extends StatelessWidget {
  WatchHistoryPage({super.key});

  final refreshController = RefreshController();

  WatchHistoryProvider watchProvider(BuildContext context) =>
      context.watch<WatchHistoryProvider>();
  WatchHistoryProvider readProvider(BuildContext context) =>
      context.read<WatchHistoryProvider>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR_PRIMARY,
      body: Stack(
        children: [
          BackgroundTopImage(),

          //
          Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              //
              MediaQuery.of(context).padding.top.heightSpace(),

              // 導航列
              initNavigationBar(context),

              // 數據列表
              Expanded(
                child: SmartRefresher(
                  controller: refreshController,
                  onRefresh: onRefresh,
                  onLoading: onLoading,
                  child: ListView.separated(
                    padding: EdgeInsets.all(12),
                    separatorBuilder: (context, index) => 12.heightSpace(),
                    itemCount: watchProvider(context).items.length,
                    itemBuilder: (context, index) {
                      return initCell(context, index);
                    },
                  ),
                ),
              ),

              // 刪除按鈕
              if (watchProvider(context).isEditedMode)
                Column(
                  children: [
                    20.heightSpace(),

                    GestureDetector(
                      onTap: () {
                        readProvider(context).didPressedDelete();
                      },
                      child: Container(
                        height: 44,
                        margin: EdgeInsets.symmetric(horizontal: 24),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: watchProvider(context).selectedItems.isEmpty
                                ? [Color(0xFF4B4B4B), Color(0xFF7D7D7D)]
                                : [Color(0xFF5718CC), Color(0xFF9459FF)],
                            begin: AlignmentGeometry.centerLeft,
                            end: AlignmentGeometry.centerRight,
                          ),
                          borderRadius: BorderRadius.circular(22),
                        ),
                        alignment: Alignment.center,
                        child: Text(local(context).delete, style: inter700_16),
                      ),
                    ),

                    MediaQuery.of(context).padding.bottom.heightSpace(),
                  ],
                ),
            ],
          ),
        ],
      ),
    );
  }

  // 頂部導航列
  Widget initNavigationBar(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: Stack(
        children: [
          Positioned(
            left: 8,
            right: 8,
            top: 8,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // 左側: 返回按鈕/全選按鈕
                // isEditedMode true: 全選按鈕, false: 返回按鈕
                watchProvider(context).isEditedMode
                    ? DigiplusCheckBox(
                        isSelected: watchProvider(context).isSelectedAll,
                        didPressed: (value) {
                          readProvider(context).didPressedBack();
                        },
                      )
                    : Size32Button(
                        assets: 'assets/images/utils/icon_left_arrow_24.png',
                        onTap: () => Get.back(),
                      ),

                // 右側: 編輯按鈕
                Size32Button(
                  assets: 'assets/images/home/icon_edit_24.png',
                  onTap: () {
                    context.read<WatchHistoryProvider>().didPressedPen();
                  },
                ),
              ],
            ),
          ),
          Center(child: Text(local(context).watch_history, style: inter500_20)),
        ],
      ),
    );
  }

  // 數據單元
  Widget initCell(BuildContext context, int index) {
    return GestureDetector(
      onTap: () {
        readProvider(context).didPressedItem(index);
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          border: BoxBorder.all(color: Color(0xFF5F34A1), width: 1),
        ),
        child: SizedBox(
          height: 87,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(width: 58, height: 87, color: Colors.red),
              12.widthSpace(),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // 標題
                        Text('12sdf', style: inter500_14),

                        // 標題右側的勾選按鈕
                        readProvider(context).isEditedMode
                            ? DigiplusCheckBox(
                                boxSize: 12,
                                symbolkSize: 10,
                                isSelected: watchProvider(
                                  context,
                                ).isSelectedItem(index),
                                didPressed: (isSelected) {
                                  readProvider(context).didSelectedItem(index);
                                },
                              )
                            : Container(),
                      ],
                    ),
                    6.heightSpace(),
                    Row(
                      children: [
                        Image.asset('assets/images/home/icon_history.png'),
                        6.widthSpace(),
                        // 描述
                        Text('12sdf', style: inter300_12),
                      ],
                    ),
                    Spacer(),
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            height: 4,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            clipBehavior: Clip.hardEdge,
                            child: Row(
                              children: [
                                Container(
                                  width: 40,
                                  height: 4,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(2),
                                    gradient: LinearGradient(
                                      colors: [
                                        Color(0xFF00DFA5),
                                        Color(0xFF60EFFF),
                                      ],
                                      begin: AlignmentGeometry.topCenter,
                                      end: AlignmentGeometry.bottomCenter,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        8.widthSpace(),
                        Text('38:57', style: inter300_12),
                        8.widthSpace(),
                        Text('EP 6/50', style: inter300_12),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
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
