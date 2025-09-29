import 'dart:math';

import 'package:dashflix/root/profile/my_list/my_list_provider.dart';
import 'package:dashflix/utils/colors.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/digiplus_widgets/digiplus_navigation_bar.dart';
import 'package:dashflix/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

//
class MyListPage extends StatelessWidget {
  const MyListPage({super.key});

  @override
  Widget build(BuildContext context) {
    MyListProvider readProvider = context.read<MyListProvider>();
    MyListProvider watchProvider = context.watch<MyListProvider>();

    return Scaffold(
      backgroundColor: COLOR_PRIMARY,
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            DigiplusNavigationBar.push(local(context).my_list),
            Expanded(
              child: ListView.separated(
                padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).padding.bottom,
                ),
                separatorBuilder: (context, index) => 10.heightSpace(),
                itemCount: sww(watchProvider),
                itemBuilder: (context, index) {
                  return initRow(readProvider, context, index);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  int sww(MyListProvider watchProvider) {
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

    for (var i = index; i < index + 3; i++) {
      // 當 i 超過 items 數量時，添加空白 Cell
      widgets.add(
        i >= readProvider.items.length
            ? SizedBox(width: itemWidth, height: itemHeight)
            : initCell(readProvider, i, itemWidth, itemHeight),
      );
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: widgets,
    );
  }

  Widget initCell(
    MyListProvider readProvider,
    int index,
    double itemWidth,
    double itemHeight,
  ) {
    return GestureDetector(
      onTap: () => readProvider.didPressedAt(index),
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
                  Container(decoration: BoxDecoration(color: Colors.blue)),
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
                        'EP 100',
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
              'Blade Runner',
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
