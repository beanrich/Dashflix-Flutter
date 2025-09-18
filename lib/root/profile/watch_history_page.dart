import 'package:dashflix/root/profile/sdfowo.dart';
import 'package:dashflix/utils/digiplus_checkbox.dart';
import 'package:dashflix/utils/colors.dart';
import 'package:dashflix/utils/extension/double.dart';
import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/state_manager.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class WatchHistoryPage extends StatefulWidget {
  const WatchHistoryPage({super.key});

  @override
  WatchHistoryPageState createState() => WatchHistoryPageState();
}

class WatchHistoryPageState extends State<WatchHistoryPage> {
  final refreshController = RefreshController();
  bool isEditedMode = false; // 是否為編輯模式
  List<int> items = [];
  List<int> selectedItems = [];
  bool isSelectAll() => selectedItems.length == items.length; // 是否為全選模式

  @override
  void initState() {
    super.initState();

    // 填充假數據
    for (var i = 0; i < 10; i++) {
      items.add(i);
    }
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
              initNavigationBar(),

              // 數據列表
              Expanded(
                child: SmartRefresher(
                  controller: refreshController,
                  onRefresh: onRefresh,
                  onLoading: onLoading,
                  child: ListView.separated(
                    padding: EdgeInsets.all(12),
                    separatorBuilder: (context, index) => 12.heightSpace(),
                    itemCount: items.length,
                    itemBuilder: (context, index) {
                      return initCell(index);
                    },
                  ),
                ),
              ),

              // 刪除按鈕
              if (isEditedMode)
                Column(
                  children: [
                    20.heightSpace(),

                    GestureDetector(
                      onTap: () {
                        if (selectedItems.isEmpty) return;

                        print('did pressed delete');
                      },
                      child: Container(
                        height: 44,
                        margin: EdgeInsets.symmetric(horizontal: 24),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: selectedItems.isEmpty
                                ? [Color(0xFF4B4B4B), Color(0xFF7D7D7D)]
                                : [Color(0xFF5718CC), Color(0xFF9459FF)],
                            begin: AlignmentGeometry.centerLeft,
                            end: AlignmentGeometry.centerRight,
                          ),
                          borderRadius: BorderRadius.circular(22),
                        ),
                        alignment: Alignment.center,
                        child: Text('Delete', style: inter700_16),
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
  Widget initNavigationBar() {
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
                isEditedMode
                    ? DigiplusCheckBox(
                        isSelected: isSelectAll(),
                        didPressed: didPressedBackButton,
                      )
                    : GestureDetector(
                        onTap: () => Get.back(),
                        child: Container(
                          width: 32,
                          height: 32,
                          color: Colors.transparent,
                          alignment: Alignment.center,
                          child: Image.asset(
                            'assets/images/utils/icon_left_arrow_24.png',
                          ),
                        ),
                      ),

                // 右側: 編輯按鈕
                GestureDetector(
                  onTap: () {
                    setState(() {
                      isEditedMode = !isEditedMode;
                      selectedItems = [];
                    });
                  },
                  child: Container(
                    width: 32,
                    height: 32,
                    color: Colors.transparent,
                    alignment: Alignment.center,
                    child: Image.asset('assets/images/home/icon_edit_24.png'),
                  ),
                ),
              ],
            ),
          ),
          Center(child: Text('Watch History', style: inter500_20)),
        ],
      ),
    );
  }

  // 數據單元
  Widget initCell(int index) {
    return GestureDetector(
      onTap: () {
        print(index);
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
                        isEditedMode
                            ? DigiplusCheckBox(
                                boxSize: 12,
                                symbolkSize: 10,
                                isSelected: isSelectedItem(index),
                                didPressed: (isSelected) {
                                  didSelectedItem(index);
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
  bool isSelectedItem(int index) {
    for (var i = 0; i < selectedItems.length; i++) {
      if (selectedItems[i] == index) {
        return true;
      }
    }
    return false;
  }

  // 點擊: 返回按鈕
  void didPressedBackButton(bool isSelected) {
    if (isEditedMode) {
      selectedItems.clear();
      if (isSelected) {
        for (var i = 0; i < items.length; i++) {
          selectedItems.add(i);
        }
      }

      setState(() {});
    } else {
      Get.back();
    }
  }

  // 點擊: 選擇/取消選擇 特定劇集
  void didSelectedItem(int index) {
    // 先判斷是否已選擇 => 刪除
    for (var i = 0; i < selectedItems.length; i++) {
      if (selectedItems[i] == index) {
        selectedItems.removeAt(i);
        setState(() {});
        return;
      }
    }

    // 未選擇 => 添加
    selectedItems.add(index);
    setState(() {});
  }
}
