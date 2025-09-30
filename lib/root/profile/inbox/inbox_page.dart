import 'package:dashflix/root/profile/inbox/inbox_provider.dart';
import 'package:dashflix/root/profile/background_top_image.dart';
import 'package:dashflix/utils/colors.dart';
import 'package:dashflix/utils/digiplus_widgets/digiplus_navigation_bar.dart';
import 'package:dashflix/utils/widgets/empty_view.dart';
import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:dashflix/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class InboxPage extends StatelessWidget {
  const InboxPage({super.key});

  @override
  Widget build(BuildContext context) {
    InboxProvider watchProvider = context.watch<InboxProvider>();
    InboxProvider readProvider = context.read<InboxProvider>();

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
                  child: DigiplusNavigationBar.push(
                    local(context).inbox,
                    titleTextAlign: TextAlign.center,
                  ),
                ),

                // 數據列表
                Expanded(
                  child: SmartRefresher(
                    onRefresh: readProvider.onRefresh,
                    onLoading: readProvider.onLoading,
                    controller: readProvider.refreshController,
                    child: watchProvider.items.isEmpty
                        ? EmptyView()
                        : ListView.builder(
                            itemCount: watchProvider.items.length,
                            itemBuilder: (context, index) {
                              return initCell(readProvider, index);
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
  Widget initCell(InboxProvider readProvider, int index) {
    return GestureDetector(
      onTap: () => readProvider.didPressedAt(index),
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
}
