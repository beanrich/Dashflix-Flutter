import 'package:dashflix/models/collect_model.dart';
import 'package:dashflix/root/profile/background_top_image.dart';
import 'package:dashflix/root/profile/my_list/my_list_provider.dart';
import 'package:dashflix/utils/colors.dart';
import 'package:dashflix/utils/digiplus_widgets/digiplus_network_image.dart';
import 'package:dashflix/utils/digiplus_widgets/digiplus_refresh_header.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/digiplus_widgets/digiplus_navigation_bar.dart';
import 'package:dashflix/utils/utils.dart';
import 'package:dashflix/utils/widgets/empty_view.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

//
class MyListPage extends StatelessWidget {
  const MyListPage({super.key});

  @override
  Widget build(BuildContext context) {
    var readProvider = context.read<MyListProvider>();
    var watchProvider = context.watch<MyListProvider>();

    return Scaffold(
      backgroundColor: COLOR_PRIMARY,
      body: Stack(
        children: [
          BackgroundTopImage(),

          //
          Column(
            mainAxisSize: MainAxisSize.max,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DigiplusNavigationBar.push(
                local(context).my_list,
                titleTextAlign: TextAlign.center,
              ),
              6.heightSpace(),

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
                          separatorBuilder: (context, index) =>
                              10.heightSpace(),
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
            ],
          ),
        ],
      ),
    );
  }

  // 數據單元
  Widget initCell(
    MyListProvider readProvider,
    MyListProvider watchProvider,
    BuildContext context,
    CollectModel item,
  ) {
    return GestureDetector(
      onTap: () => readProvider.didPressedAt(item),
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
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
