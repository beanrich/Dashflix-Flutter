import 'package:dashflix/models/media_model.dart';
import 'package:dashflix/root/home/media_cover.dart';
import 'package:dashflix/root/profile/auto_unlock_history/auto_unlock_history_provider.dart';
import 'package:dashflix/root/profile/background_top_image.dart';
import 'package:dashflix/utils/colors.dart';
import 'package:dashflix/utils/digiplus_widgets/digiplus_refresh_header.dart';
import 'package:dashflix/utils/digiplus_widgets/digiplus_navigation_bar.dart';
import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:dashflix/utils/utils.dart';
import 'package:dashflix/utils/widgets/empty_view.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class AutoUnlockHistoryPage extends StatelessWidget {
  const AutoUnlockHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    var readProvider = context.read<AutoUnlockHistoryProvider>();
    var watchProvider = context.watch<AutoUnlockHistoryProvider>();

    return Scaffold(
      backgroundColor: COLOR_PRIMARY,
      body: Stack(
        children: [
          BackgroundTopImage(),
          Column(
            children: [
              DigiplusNavigationBar.push(
                local(context).auto_unlock_history,
                titleTextAlign: TextAlign.center,
              ),
              Expanded(child: initList(readProvider, watchProvider, context)),
            ],
          ),
        ],
      ),
    );
  }

  //
  Widget initList(
    AutoUnlockHistoryProvider readProvider,
    AutoUnlockHistoryProvider watchProvider,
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
              separatorBuilder: (context, index) => 16.heightSpace(),
              itemCount: watchProvider.items.length,
              itemBuilder: (context, index) {
                return initCell(readProvider, context, index);
              },
            ),
    );
  }

  //
  Widget initCell(
    AutoUnlockHistoryProvider readProvider,
    BuildContext context,
    int index,
  ) {
    return GestureDetector(
      onTap: () => readProvider.didPressedAt(index),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            SizedBox(
              width: 108,
              height: 143,
              child: MediaCover(
                imageUrl: 'testtest',
                tagText: '',
                tagBackgroundIndex: 0,
                playCount: 0,
              ),
            ),
            8.widthSpace(),
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'My Ex Begs me to love him again love him again',
                    style: inter500_12,
                    maxLines: 2,
                  ),
                  4.heightSpace(),
                  Text(
                    local(context).dramas_on_trend,
                    style: inter400_12_50,
                    maxLines: 1,
                  ),
                  4.heightSpace(),
                  Text(
                    'Dramas on trend 0 Dramas on 098879 trendDramas kiviyo on trend 0 Dramas',
                    style: inter400_12_50,
                    maxLines: 2,
                  ),
                  // Spacer(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Switch(
                        value: false,
                        onChanged: null,
                        activeTrackColor: Color(0xFF0BE1AF),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
