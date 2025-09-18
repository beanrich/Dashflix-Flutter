import 'package:cached_network_image/cached_network_image.dart';
import 'package:dashflix/root/short/short_detail_page.dart';
import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class StortPage extends StatefulWidget {
  const StortPage({super.key});

  @override
  StortPageState createState() => StortPageState();
}

class StortPageState extends State<StortPage> {
  var pageController = PageController();

  @override
  void initState() {
    super.initState();

    // pageController.addListener(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView.builder(
        controller: pageController,
        onPageChanged: (value) {
          print('pageController onPageChanged');
        },
        scrollDirection: Axis.vertical,
        itemCount: 10,
        itemBuilder: (context, index) {
          return initCell(index);
        },
      ),
    );
  }

  //
  Widget initCell(int index) {
    return Stack(
      children: [
        Positioned.fill(
          child: CachedNetworkImage(
            imageUrl:
                'https://img.girlstalk.cc/images/media/2017/01/GAKYqMcp.jpg',
            fit: BoxFit.cover,
          ),
        ),

        Positioned(left: 12, right: 12, bottom: 12, child: initBottomView()),
      ],
    );
  }

  // 底部: 劇集訊息
  Widget initBottomView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(
          child: GestureDetector(
            onTap: () {
              print('Watch All 56 Episodes');
              Get.to(ShortDetailPage());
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
                  Text('Watch All 56 Episodes', style: inter500_12),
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
