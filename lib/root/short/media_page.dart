import 'package:dashflix/utils/digiplus_widgets/digiplus_network_image.dart';
import 'package:dashflix/root/short/media_provider.dart';
import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:dashflix/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class MediaPage extends StatelessWidget {
  MediaPage({super.key});

  final PageController pageController = PageController();

  @override
  Widget build(BuildContext context) {
    ShortProvider watchProvider = context.watch<ShortProvider>();
    ShortProvider readProvider = context.read<ShortProvider>();

    return Scaffold(
      body: SmartRefresher(
        controller: readProvider.refreshController,
        onRefresh: () => readProvider.onRefresh(),
        onLoading: () => readProvider.onLoading(),
        child: PageView.builder(
          controller: pageController,
          onPageChanged: (index) => readProvider.didChangedPage(index),
          scrollDirection: Axis.vertical,
          itemCount: watchProvider.items.length,
          itemBuilder: (context, index) {
            return initCell(context, index);
          },
        ),
      ),
    );
  }

  //
  Widget initCell(BuildContext context, int index) {
    return Stack(
      children: [
        Positioned.fill(
          child: Container(
            color: Color(0xFF4E4E4E),
            child: DigiplusNetworkImage(
              'https://img.girlstalk.cc/images/media/2017/01/GAKYqMcp.jpg',
              fit: BoxFit.contain,
            ),
          ),
        ),

        // Positioned.fill(child: VideoPlayer(controller))
        Positioned(
          left: 12,
          right: 12,
          bottom: 12,
          child: initBottomView(context),
        ),
      ],
    );
  }

  // 底部: 劇集訊息
  Widget initBottomView(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(
          child: GestureDetector(
            onTap: () {
              context.read<ShortProvider>().didPressedWatchAll();
            },
            child: Container(
              width: 184,
              height: 36,
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset('assets/images/short/icon_media.png'),
                  8.widthSpace(),

                  Text(
                    local(context).watch_all_n_episodes(56),
                    style: inter500_12,
                  ),
                ],
              ),
            ),
          ),
        ),
        Text(
          'Crown of the Burning Winter Queen',
          style: inter500_14,
          maxLines: 1,
        ),
        7.heightSpace(),
        Text(
          'You need to play 1 first and then 2 to win. There is no skill in this game, as long as you dare to bet Come and place …',
          style: inter400_12,
          maxLines: 2,
        ),
      ],
    );
  }
}
