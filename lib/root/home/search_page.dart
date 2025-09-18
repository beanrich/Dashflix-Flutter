import 'package:dashflix/root/home/drama_cover.dart';
import 'package:dashflix/root/profile/sdfowo.dart';
import 'package:dashflix/utils/colors.dart';
import 'package:dashflix/utils/digiplus_widgets/digiplus_refresh_header.dart';
import 'package:dashflix/utils/extension/double.dart';
import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  SearchPageState createState() => SearchPageState();
}

class SearchPageState extends State<SearchPage> {
  var textController = TextEditingController();
  var refreshController = RefreshController();

  @override
  void initState() {
    super.initState();

    // controller.text = '222';

    textController.addListener(() {
      // textController.
    });

    // textController.is
  }

  void onLoading() {
    print('onLoading');
    endRefresh();
  }

  void onRefresh() {
    print('onRefresh');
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

          Column(
            children: [
              //
              MediaQuery.of(context).padding.top.heightSpace(),

              // 搜索條
              initSearchBar(),

              // 結果列表
              Expanded(
                child: SmartRefresher(
                  controller: refreshController,
                  onRefresh: endRefresh,
                  onLoading: onLoading,
                  header: DigiplusRefreshHeader(),
                  child: ListView.separated(
                    padding: EdgeInsets.all(16),
                    separatorBuilder: (context, index) => 16.heightSpace(),
                    itemCount: 3,
                    itemBuilder: (context, index) {
                      return index == 0
                          ? initCell(index)
                          : index == 1
                          ? initCell(index, isHot: true)
                          : initCell(index, isNow: true);
                    },
                  ),
                ),
              ),

              //
              MediaQuery.of(context).padding.bottom.heightSpace(),
            ],
          ),
        ],
      ),
    );
  }

  // 頂部: 搜索條
  Widget initSearchBar() {
    return Container(
      height: 48,
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Get.back(),
            child: Container(
              width: 32,
              height: 32,
              alignment: Alignment.center,
              child: Icon(
                Icons.arrow_back_ios_new,
                color: Colors.white,
                size: 24,
              ),
            ),
          ),
          12.widthSpace(),
          Expanded(
            child: Container(
              height: 42,
              padding: EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Color(0x80404040),
                borderRadius: BorderRadius.circular(21),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: TextField(
                      controller: textController,
                      style: inter400_16,
                      decoration: InputDecoration(
                        hintText: 'do re me',
                        hintStyle: inter400_16_50,
                        border: InputBorder.none,
                      ),
                      onChanged: (value) {
                        setState(() {});
                      },
                    ),
                  ),

                  //
                  textController.text.isEmpty
                      ? GestureDetector(
                          onTap: didPressedSearch,
                          child: Icon(
                            Icons.search,
                            color: Colors.white,
                            size: 24,
                          ),
                        )
                      : GestureDetector(
                          onTap: () {
                            textController.clear();
                            setState(() {});
                          },
                          child: Container(
                            width: 20,
                            height: 20,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              Icons.clear,
                              color: Colors.black,
                              size: 18,
                            ),
                          ),
                        ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget initCell(int index, {bool isHot = false, bool isNow = false}) {
    return GestureDetector(
      onTap: () {
        print(index);
      },
      child: Container(
        color: Colors.transparent,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 左側: 封面圖
            SizedBox(width: 108, height: 143, child: DramaCover()),
            8.widthSpace(),

            // 右側: 影集標題和描述
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('data', style: inter500_12),
                4.heightSpace(),
                Text('234234', style: inter400_12_50),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // 點擊: 搜索按鈕
  void didPressedSearch() {
    print('didPressedSearch');
  }
}
