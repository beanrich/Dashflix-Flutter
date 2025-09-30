import 'package:dashflix/root/home/drama_cover.dart';
import 'package:dashflix/root/home/scroll_banner_widget.dart';
import 'package:dashflix/root/short/media_detail/media_detail_page.dart';
import 'package:dashflix/root/short/media_detail/media_detail_provider.dart';
import 'package:dashflix/utils/digiplus_widgets/digiplus_refresh_header.dart';
import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:provider/provider.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class HomeChannel extends StatefulWidget {
  const HomeChannel({super.key});

  @override
  HomeChannelState createState() => HomeChannelState();
}

class HomeChannelState extends State<HomeChannel> {
  var refreshController = RefreshController();

  @override
  Widget build(BuildContext context) {
    return SmartRefresher(
      controller: refreshController,
      onRefresh: onRefresh,
      onLoading: onLoading,
      header: DigiplusRefreshHeader(),
      child: ListView.builder(
        itemCount: 10,
        itemBuilder: (context, index) {
          return index == 0 ? ScrollBannerWidget([1, 2, 3]) : initGridView();
        },
      ),
    );
  }

  Widget initGridView() {
    return GridView.builder(
      padding: EdgeInsets.symmetric(horizontal: 16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 16.0,
        crossAxisSpacing: 10.0,
        childAspectRatio: 108.0 / 209.0,
      ),
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: 3,
      itemBuilder: (context, index) {
        return initCell(index);
      },
    );
  }

  //
  Widget initCell(int index) {
    return GestureDetector(
      onTap: () {
        Get.to(
          ChangeNotifierProvider(
            create: (context) => MediaDetailProvider(),
            child: ShortDetailPage(),
          ),
        );
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AspectRatio(aspectRatio: 108.0 / 143.0, child: DramaCover()),
          8.heightSpace(),
          Text(
            'My Ex Begs me to love him again',
            style: inter500_12,
            maxLines: 2,
          ),
          4.heightSpace(),
          Text('Dramas on trend', style: inter400_12_50, maxLines: 1),
        ],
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
