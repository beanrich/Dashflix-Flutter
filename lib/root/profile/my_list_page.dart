import 'package:dashflix/utils/colors.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/digiplus_widgets/navigation_bar.dart';
import 'package:dashflix/utils/utils.dart';
import 'package:flutter/material.dart';

//
class MyListPage extends StatelessWidget {
  const MyListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR_PRIMARY,
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            DigiPlusNavigationBar(local(context).my_list, showBack: true),
            Expanded(
              child: ListView(
                children: [
                  24.heightSpace(),
                  Text(
                    '1724 ${local(context).results}',
                    style: interStyle(
                      w400,
                      12,
                      color: Colors.white.withAlpha(97),
                    ),
                  ),
                  16.heightSpace(),
                  initRow(context),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget initRow(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [initCell(context), initCell(context), initCell(context)],
    );
  }

  Widget initCell(BuildContext context) {
    double maxWidth = MediaQuery.of(context).size.width;
    double itemWidth = (maxWidth - 2 * 16 - 2 * 12) / 3.0;
    double itemHeight = itemWidth * (124.0 / 88.0);

    return GestureDetector(
      onTap: () {
        print('did pressed my list');
      },
      child: Container(
        constraints: BoxConstraints(maxWidth: itemWidth),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: itemWidth,
              height: itemHeight,
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            8.heightSpace(),
            Text(
              'Blade Runnerasdfsdfsafasdfs',
              style: inter500_12,
              maxLines: 1,
            ),
          ],
        ),
      ),
    );
  }
}
