import 'package:dashflix/models/bonus_acquisition_history_model.dart';
import 'package:dashflix/root/profile/background_top_image.dart';
import 'package:dashflix/root/profile/bonus_acquisition_history/bonus_acquisition_history_provider.dart';
import 'package:dashflix/utils/colors.dart';
import 'package:dashflix/utils/digiplus_widgets/digiplus_refresh_header.dart';
import 'package:dashflix/utils/digiplus_widgets/navigation_bar.dart';
import 'package:dashflix/utils/empty_view.dart';
import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:provider/provider.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class BonusAcquisitionHistoryPage extends StatelessWidget {
  BonusAcquisitionHistoryPage({super.key});

  final RefreshController refreshController = RefreshController();

  BonusAcquisitionHistoryProvider watchProvider2(BuildContext context) =>
      context.watch<BonusAcquisitionHistoryProvider>();
  BonusAcquisitionHistoryProvider readProvider2(BuildContext context) =>
      context.read<BonusAcquisitionHistoryProvider>();

  @override
  Widget build(BuildContext context) {
    var readProvider = context.read<BonusAcquisitionHistoryProvider>();
    var watchProvider = context.watch<BonusAcquisitionHistoryProvider>();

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
                  local(context).bonus_acquisition_history,
                  showBack: true,
                ),
              ),
              Expanded(
                child: SmartRefresher(
                  onRefresh: () => onRefresh(context),
                  onLoading: onLoading,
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
                            return initCell(readProvider.items[index]);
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
  Widget initCell(BonusAcquisitionHistoryModel item) {
    return GestureDetector(
      child: Container(
        height: 100,
        padding: EdgeInsets.all(30),
        decoration: BoxDecoration(
          color: Colors.amber,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [Text('1 Bonus'), Text('2025-09-04')],
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [Text('Watch'), Text('Expired')],
            ),
          ],
        ),
      ),
    );
  }

  //
  void onRefresh(BuildContext context) {
    endRefresh();

    readProvider2(context).loadData();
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
