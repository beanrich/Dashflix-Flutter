import 'package:dashflix/root/profile/inbox/inbox_provider.dart';
import 'package:dashflix/root/profile/background_top_image.dart';
import 'package:dashflix/utils/colors.dart';
import 'package:dashflix/utils/digiplus_widgets/navigation_bar.dart';
import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:dashflix/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class InboxPage extends StatelessWidget {
  InboxPage({super.key});

  final RefreshController refreshController = RefreshController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR_PRIMARY,
      body: Stack(
        children: [
          BackgroundTopImage(),

          Positioned.fill(
            child: Column(
              mainAxisSize: MainAxisSize.max,
              children: [
                // 頂部導航
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12),
                  child: DigiPlusNavigationBar(
                    local(context).inbox,
                    showBack: true,
                    titleTextAlign: TextAlign.center,
                  ),
                ),

                // 數據列表
                Expanded(
                  child: SmartRefresher(
                    onRefresh: onRefresh,
                    onLoading: onLoading,
                    controller: refreshController,
                    child: ListView.builder(
                      itemCount: 10,
                      itemBuilder: (context, index) {
                        return initCell(context, index);
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  //
  Widget initCell(BuildContext context, int index) {
    return GestureDetector(
      onTap: () {
        context.read<InboxProvider>().didPressedAt(index);
      },
      child: Container(
        height: 72,
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(width: 24, height: 24, color: Colors.red),
                16.widthSpace(),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('New drama arrival! 🔥', style: inter500_14),
                    8.heightSpace(),
                    Text('232325', style: inter400_12_50),
                  ],
                ),
              ],
            ),
            Spacer(),
            Text('2025/02/07', style: inter400_10_50),
          ],
        ),
      ),
    );
  }

  //
  void onRefresh() {
    endRefresh();
  }

  //
  void onLoading() {
    endRefresh();
  }

  void endRefresh() {
    if (refreshController.isRefresh) refreshController.refreshCompleted();
    if (refreshController.isLoading) refreshController.loadComplete();
  }
}
