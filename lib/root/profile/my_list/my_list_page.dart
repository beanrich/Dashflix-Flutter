import 'dart:math';

import 'package:dashflix/models/collect_model.dart';
import 'package:dashflix/root/home/media_cover.dart';
import 'package:dashflix/root/profile/my_list/my_list_provider.dart';
import 'package:dashflix/utils/colors.dart';
import 'package:dashflix/utils/digiplus_widgets/digiplus_refresh_header.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/digiplus_widgets/digiplus_navigation_bar.dart';
import 'package:dashflix/utils/utils.dart';
import 'package:dashflix/utils/widgets/empty_view.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:provider/provider.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

//
class MyListPage extends StatelessWidget {
  const MyListPage({super.key});

  @override
  Widget build(BuildContext context) {
    MyListProvider readProvider = context.read<MyListProvider>();
    MyListProvider watchProvider = context.watch<MyListProvider>();

    return Scaffold(
      backgroundColor: COLOR_PRIMARY,
      body: Column(
        mainAxisSize: MainAxisSize.max,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DigiplusNavigationBar.push(local(context).my_list),
          6.heightSpace(),

          // 結果數量
          Container(
            padding: EdgeInsets.only(left: 16),
            child: Text(
              '${readProvider.items.length} ${local(context).results}',
              style: inter400_12_50,
            ),
          ),

          // 數據列表
          Expanded(
            child: SmartRefresher(
              controller: readProvider.refreshController,
              onRefresh: () => readProvider.onRefresh(),
              onLoading: () => readProvider.onLoading(),
              header: DigiplusRefreshHeader(),
              child: watchProvider.items.isEmpty
                  ? EmptyView()
                  : ListView.separated(
                      padding: EdgeInsets.only(
                        top: 8,
                        left: 16,
                        right: 16,
                        bottom: MediaQuery.of(context).padding.bottom,
                      ),
                      separatorBuilder: (context, index) => 10.heightSpace(),
                      itemCount: getCount(watchProvider),
                      itemBuilder: (context, index) {
                        return initRow(readProvider, context, index);
                      },
                    ),
            ),
          ),
        ],
      ),
    );
  }

  int getCount(MyListProvider watchProvider) {
    int a = watchProvider.items.length;
    double c = a / 3.0;
    // int b = a % 3 ==0 ? b / 3

    if (c.ceil() == c && c.floor() == c) {
      return c.toInt();
    }

    return (c + 1).floor();
  }

  Widget initRow(MyListProvider readProvider, BuildContext context, int rows) {
    List<Widget> widgets = [];
    int index = 3 * rows;
    double maxWidth = MediaQuery.of(context).size.width;
    double itemWidth = (maxWidth - 2 * 16 - 2 * 12) / 3.0;
    double itemHeight = itemWidth * (124.0 / 88.0);

    // 當 i 超過 items 數量時，添加空白 Cell
    for (var i = index; i < index + 3; i++) {
      widgets.add(
        i >= readProvider.items.length
            ? SizedBox(width: itemWidth, height: itemHeight)
            : initCell(
                readProvider,
                readProvider.items[i],
                itemWidth,
                itemHeight,
              ),
      );
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: widgets,
    );
  }

  Widget initCell(
    MyListProvider readProvider,
    CollectModel item,
    double itemWidth,
    double itemHeight,
  ) {
    return GestureDetector(
      onTap: () => readProvider.didPressedAt(item),
      child: Container(
        constraints: BoxConstraints(maxWidth: itemWidth),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: itemWidth,
              height: itemHeight,
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(4)),
              clipBehavior: Clip.hardEdge,
              child: Stack(
                children: [
                  // MediaCover(item),
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      height: 30,
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      color: Colors.black.withAlpha(128),
                      alignment: Alignment.centerRight,
                      child: Text(
                        'EP ${item.last_chapter}',
                        style: inter500_10,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            8.heightSpace(),
            Text(
              item.theater_name,
              style: inter500_12,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
