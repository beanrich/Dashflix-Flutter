import 'package:dashflix/models/home_channel_column_model.dart';
import 'package:dashflix/utils/digiplus_widgets/digiplus_network_image.dart';
import 'package:dashflix/utils/extension/int.dart';
import 'package:flutter/material.dart';

class ScrollBannerWidget extends StatefulWidget {
  final List<HomeChannelColumnModel> items;
  final int currentIndex; // 當前索引
  final Function(HomeChannelColumnModel item)? onTap;

  const ScrollBannerWidget(
    this.items, {
    super.key,
    this.currentIndex = 0,
    this.onTap,
  });

  @override
  ScrollBannerWidgetState createState() => ScrollBannerWidgetState();
}

class ScrollBannerWidgetState extends State<ScrollBannerWidget> {
  int pageIndex = 0;
  var pageController = PageController();

  @override
  void initState() {
    super.initState();

    pageIndex = widget.currentIndex;
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 190,
      margin: EdgeInsets.only(bottom: 12),
      child: Stack(
        children: [
          PageView.builder(
            controller: PageController(viewportFraction: 0.8, initialPage: 0),
            onPageChanged: (value) {
              setState(() {
                pageIndex = value;
              });
            },
            itemCount: widget.items.length,
            itemBuilder: (context, index) {
              return initCell(index);
            },
          ),

          // 頁面指示條
          Positioned(left: 0, right: 0, bottom: 5, child: initStatusBar()),
        ],
      ),
    );
  }

  Widget initCell(int index) {
    HomeChannelColumnModel item = widget.items[index];

    return GestureDetector(
      onTap: () {
        if (widget.onTap != null) {
          widget.onTap!(item);
        }
      },
      child: AspectRatio(
        aspectRatio: 338.0 / 190.0,
        child: Container(
          margin: EdgeInsets.only(
            left: index == 0 ? 0 : 5,
            right: index == 2 ? 0 : 5,
          ),
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(20)),
          clipBehavior: Clip.hardEdge,
          child: DigiplusNetworkImage(
            item.img_url,
            placeholder: 'assets/images/utils/placeholder_horizontal_large.png',
          ),
        ),
      ),
    );
  }

  //
  Widget initStatusBar() {
    List<Widget> widgets = [];

    for (var i = 0; i < widget.items.length; i++) {
      if (widgets.isNotEmpty) widgets.add(8.widthSpace());

      bool isSelected = i == pageIndex;

      widgets.add(
        Container(
          width: isSelected ? 18 : 5,
          height: 5,
          decoration: BoxDecoration(
            color: Colors.white.withAlpha(isSelected ? 255 : 128),
            borderRadius: BorderRadius.circular(2.5),
          ),
        ),
      );
    }

    return Row(mainAxisAlignment: MainAxisAlignment.center, children: widgets);
  }
}
