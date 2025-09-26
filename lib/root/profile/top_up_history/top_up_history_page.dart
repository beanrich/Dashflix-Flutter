import 'package:dashflix/root/profile/background_top_image.dart';
import 'package:dashflix/root/profile/top_up_history/top_up_history_provider.dart';
import 'package:dashflix/utils/colors.dart';
import 'package:dashflix/utils/digiplus_widgets/digiplus_refresh_header.dart';
import 'package:dashflix/utils/digiplus_widgets/navigation_bar.dart';
import 'package:dashflix/utils/empty_view.dart';
import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class TopUpHistoryPage extends StatelessWidget {
  TopUpHistoryPage({super.key});

  //  readProvider(BuildContext context) => context.read<TopUpHistoryProvider>();

  final RefreshController refreshController = RefreshController();

  @override
  Widget build(BuildContext context) {
    var watchProvider = context.watch<TopUpHistoryProvider>();
    var readProvider = context.read<TopUpHistoryProvider>();

    return Scaffold(
      backgroundColor: COLOR_PRIMARY,
      body: Stack(
        children: [
          BackgroundTopImage(),
          Column(
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12),
                child: DigiPlusNavigationBar(
                  local(context).top_up_history,
                  showBack: true,
                ),
              ),
              Expanded(
                child: SmartRefresher(
                  onRefresh: () => onRefresh(readProvider),
                  onLoading: () => onLoading(readProvider),
                  header: DigiplusRefreshHeader(),
                  controller: refreshController,
                  child: watchProvider.items.isEmpty
                      ? EmptyView()
                      : ListView.separated(
                          padding: EdgeInsets.all(30),
                          separatorBuilder: (context, index) =>
                              20.heightSpace(),
                          itemCount: watchProvider.items.length,
                          itemBuilder: (context, index) {
                            return initCell(index);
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

  //
  Widget initCell(int index) {
    return GestureDetector(
      child: Container(
        padding: EdgeInsets.all(30),
        decoration: BoxDecoration(
          color: Colors.amber,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Row(
          children: [
            Container(width: 80, height: 100, color: Colors.green),

            20.widthSpace(),
            Column(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text('data'),
                Switch(
                  value: false,
                  onChanged: (value) {
                    print(value);
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  //
  void onRefresh(TopUpHistoryProvider readProvider) {
    endRefresh();

    readProvider.loadData();
  }

  //
  void onLoading(TopUpHistoryProvider readProvider) {
    endRefresh();
  }

  void endRefresh() {
    if (refreshController.isRefresh) refreshController.refreshCompleted();
    if (refreshController.isLoading) refreshController.loadComplete();
  }
}
