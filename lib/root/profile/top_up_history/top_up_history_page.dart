import 'package:dashflix/models/payment_history_model.dart';
import 'package:dashflix/root/profile/background_top_image.dart';
import 'package:dashflix/root/profile/top_up_history/top_up_history_provider.dart';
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

class TopUpHistoryPage extends StatelessWidget {
  const TopUpHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    TopUpHistoryProvider watchProvider = context.watch<TopUpHistoryProvider>();
    TopUpHistoryProvider readProvider = context.read<TopUpHistoryProvider>();

    return Scaffold(
      backgroundColor: COLOR_PRIMARY,
      body: Stack(
        children: [
          BackgroundTopImage(),
          Column(
            children: [
              DigiplusNavigationBar.push(
                local(context).top_up_history,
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
    TopUpHistoryProvider watchProvider,
    TopUpHistoryProvider readProvider,
    BuildContext context,
  ) {
    return SmartRefresher(
      onRefresh: () => readProvider.onRefresh(),
      onLoading: () => readProvider.onLoading(),
      enablePullUp: watchProvider.items.length % 10 == 0,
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
  Widget initCell(TopUpHistoryProvider readProvider, PaymentHistoryModel item) {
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
                Text(item.title, style: inter500_14),
                12.heightSpace(),
                Text(item.createTime, style: inter400_12),
              ],
            ),
            Text(
              'PHP ${item.currencyAmount.formatThousandsPlaceholder()}',
              style: interStyle(w500, 14, color: Color(0xFF0BE1AF)),
            ),
          ],
        ),
      ),
    );
  }
}
