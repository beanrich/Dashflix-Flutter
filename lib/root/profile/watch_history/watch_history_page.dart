import 'package:dashflix/models/watch_history_model.dart';
import 'package:dashflix/root/home/media_cover.dart';
import 'package:dashflix/root/profile/background_top_image.dart';
import 'package:dashflix/root/profile/watch_history/watch_history_provider.dart';
import 'package:dashflix/utils/digiplus_widgets/digiplus_checkbox.dart';
import 'package:dashflix/utils/colors.dart';
import 'package:dashflix/utils/digiplus_widgets/digiplus_navigation_bar.dart';
import 'package:dashflix/utils/digiplus_widgets/digiplus_network_image.dart';
import 'package:dashflix/utils/extension/double.dart';
import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:dashflix/utils/widgets/alert_text.dart';
import 'package:dashflix/utils/widgets/empty_view.dart';
import 'package:dashflix/utils/widgets/purple_gradient_button.dart';
import 'package:dashflix/utils/widgets/size_32_button.dart';
import 'package:dashflix/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class WatchHistoryPage extends StatelessWidget {
  const WatchHistoryPage({super.key});

  // WatchHistoryProvider watchProvider(BuildContext context) =>
  //     context.watch<WatchHistoryProvider>();
  // WatchHistoryProvider readProvider(BuildContext context) =>
  //     context.read<WatchHistoryProvider>();

  @override
  Widget build(BuildContext context) {
    WatchHistoryProvider watchProvider = context.watch<WatchHistoryProvider>();
    WatchHistoryProvider readProvider = context.read<WatchHistoryProvider>();

    return Scaffold(
      backgroundColor: COLOR_PRIMARY,
      body: Stack(
        children: [
          BackgroundTopImage(),

          //
          Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              // 導航列
              DigiplusNavigationBar.push(
                local(context).watch_history,
                titleTextAlign: TextAlign.center,
              ),

              // 數據列表
              Expanded(
                child: SmartRefresher(
                  controller: readProvider.refreshController,
                  onRefresh: () => readProvider.onRefresh(),
                  onLoading: () => readProvider.onLoading(),
                  enablePullUp: watchProvider.items.length % 10 == 0,
                  child: watchProvider.items.isEmpty
                      ? EmptyView()
                      : ListView.separated(
                          padding: EdgeInsets.all(16),
                          separatorBuilder: (context, index) =>
                              16.heightSpace(),
                          itemCount: watchProvider.items.length,
                          itemBuilder: (context, index) {
                            return initCell(
                              readProvider,
                              watchProvider,
                              context,
                              readProvider.items[index],
                            );
                          },
                        ),
                ),
              ),

              // 刪除按鈕
              if (watchProvider.isEditedMode)
                Column(
                  children: [
                    20.heightSpace(),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 24),
                      child: PurpleGradientButton(
                        height: 44,
                        text: local(context).delete,
                        textStyle: inter700_16,
                        colors: watchProvider.selectedItems.isEmpty
                            ? [Color(0xFF4B4B4B), Color(0xFF7D7D7D)]
                            : [Color(0xFF5718CC), Color(0xFF9459FF)],
                        onTap: () {
                          readProvider.didPressedDelete();
                        },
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

  // 數據單元
  Widget initCell(
    WatchHistoryProvider readProvider,
    WatchHistoryProvider watchProvider,
    BuildContext context,
    WatchHistoryModel item,
  ) {
    return GestureDetector(
      onTap: () => readProvider.didPressedItem(item),
      child: Container(
        color: Colors.transparent,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 左側封面圖
            Container(
              width: 108,
              height: 143,
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(4)),
              clipBehavior: Clip.hardEdge,
              child: DigiplusNetworkImage(item.coverImg),
            ),
            8.widthSpace(),

            // 右側內容
            Expanded(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // 標題
                        Text(
                          item.theaterName,
                          style: inter500_12,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        4.heightSpace(),
                        Text(item.keyWords, style: inter400_12_50),
                        4.heightSpace(),
                        Text(
                          'EP.${item.currentChapter} / EP.${item.lastChapter}',
                          style: inter400_12_50,
                        ),
                      ],
                    ),
                  ),

                  // // 標題右側的勾選按鈕
                  if (readProvider.isEditedMode)
                    DigiplusCheckBox(
                      boxSize: 16,
                      symbolkSize: 12,
                      isSelected: watchProvider.isSelectedItem(item),
                      didPressed: (isSelected) {
                        readProvider.didSelectedItem(item);
                      },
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
