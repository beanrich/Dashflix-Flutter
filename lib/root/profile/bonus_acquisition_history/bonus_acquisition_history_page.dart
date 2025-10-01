import 'package:dashflix/models/bonus_acquisition_history_model.dart';
import 'package:dashflix/root/profile/background_top_image.dart';
import 'package:dashflix/root/profile/bonus_acquisition_history/bonus_acquisition_history_provider.dart';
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

class BonusAcquisitionHistoryPage extends StatelessWidget {
  const BonusAcquisitionHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    BonusAcquisitionHistoryProvider readProvider = context
        .read<BonusAcquisitionHistoryProvider>();
    BonusAcquisitionHistoryProvider watchProvider = context
        .watch<BonusAcquisitionHistoryProvider>();

    return Scaffold(
      backgroundColor: COLOR_PRIMARY,
      body: Stack(
        children: [
          BackgroundTopImage(),
          Column(
            children: [
              DigiplusNavigationBar.push(
                local(context).bonus_acquisition_history,
              ),
              Expanded(
                child: initListView(readProvider, watchProvider, context),
              ),
            ],
          ),
        ],
      ),
    );
  }

  //
  Widget initListView(
    BonusAcquisitionHistoryProvider readProvider,
    BonusAcquisitionHistoryProvider watchProvider,
    BuildContext context,
  ) {
    return SmartRefresher(
      onRefresh: () => readProvider.onRefresh(),
      onLoading: () => readProvider.onLoading(),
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
                return initCell(readProvider, readProvider.items[index]);
              },
            ),
    );
  }

  //
  Widget initCell(
    BonusAcquisitionHistoryProvider readProvider,
    BonusAcquisitionHistoryModel item,
  ) {
    return GestureDetector(
      onTap: () => readProvider.didPressedAt(item),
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
                Text('1 Bonus', style: inter500_14),
                12.heightSpace(),
                Text('2025-09-04', style: inter400_12),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Watch',
                  style: interStyle(w500, 14, color: Color(0xFF0BE1AF)),
                ),
                12.heightSpace(),
                Text('Expired', style: interStyle(w400, 12, alpha: 179)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
