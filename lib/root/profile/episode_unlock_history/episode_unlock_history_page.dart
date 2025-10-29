import 'package:dashflix/root/profile/background_top_image.dart';
import 'package:dashflix/root/profile/episode_unlock_history/episode_unlock_history_provider.dart';
import 'package:dashflix/utils/colors.dart';
import 'package:dashflix/utils/digiplus_widgets/digiplus_refresh_header.dart';
import 'package:dashflix/utils/digiplus_widgets/digiplus_navigation_bar.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:dashflix/utils/widgets/empty_view.dart';
import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class EpisodeUnlockHistoryPage extends StatelessWidget {
  const EpisodeUnlockHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    var watchProvider = context.watch<EpisodeUnlockHistoryProvider>();
    var readProvider = context.read<EpisodeUnlockHistoryProvider>();

    return Scaffold(
      backgroundColor: COLOR_PRIMARY,
      body: Stack(
        children: [
          BackgroundTopImage(),
          Column(
            children: [
              DigiplusNavigationBar.push(
                local(context).ep_unlock_history,
                titleTextAlign: TextAlign.center,
              ),
              Expanded(
                child: initListView(watchProvider, readProvider, context),
              ),
            ],
          ),
        ],
      ),
    );
  }

  //
  Widget initListView(
    EpisodeUnlockHistoryProvider readProvider,
    EpisodeUnlockHistoryProvider watchProvider,
    BuildContext context,
  ) {
    return SmartRefresher(
      onRefresh: readProvider.onRefresh,
      onLoading: readProvider.onLoading,
      header: DigiplusRefreshHeader(),
      controller: readProvider.refreshController,
      child: watchProvider.items.isEmpty
          ? EmptyView()
          : ListView.separated(
              padding: EdgeInsets.only(
                left: 16,
                right: 16,
                bottom: MediaQuery.of(context).padding.bottom,
              ),
              separatorBuilder: (context, index) => 8.heightSpace(),
              itemCount: watchProvider.items.length,
              itemBuilder: (context, index) {
                return initCell(readProvider, index);
              },
            ),
    );
  }

  //
  Widget initCell(EpisodeUnlockHistoryProvider readProvider, int index) {
    return GestureDetector(
      onTap: () => readProvider.didPressedAt(index),
      child: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Color(0xFF2C2631),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('EP.11', style: inter500_14),
                12.heightSpace(),
                Text(
                  'My Ex Begs Me to Love Him Again',
                  style: interStyle(w400, 14, alpha: 179),
                ),
                12.heightSpace(),
                Text(
                  '2025-09-11 22:21',
                  style: interStyle(w400, 12, alpha: 179),
                ),
              ],
            ),
            Text(
              '-1 Bouns',
              style: interStyle(w500, 14, color: Color(0xFF0BE1AF)),
            ),
          ],
        ),
      ),
    );
  }
}
