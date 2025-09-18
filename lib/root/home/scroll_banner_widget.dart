import 'package:cached_network_image/cached_network_image.dart';
import 'package:dashflix/utils/extension/int.dart';
import 'package:flutter/material.dart';

class ScrollBannerWidget extends StatefulWidget {
  List<int> items = [];
  int currentIndex = 0; // 當前索引

  ScrollBannerWidget(this.items, {super.key, this.currentIndex = 0});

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
    return GestureDetector(
      onTap: () {
        print(index);
      },
      child: AspectRatio(
        aspectRatio: 338.0 / 190.0,
        child: Container(
          margin: EdgeInsets.only(
            left: index == 0 ? 0 : 5,
            right: index == 2 ? 0 : 5,
          ),
          decoration: BoxDecoration(
            color: Colors.amber.withAlpha(80 * (1 + index)),
            borderRadius: BorderRadius.circular(20),
          ),
          clipBehavior: Clip.hardEdge,
          child: CachedNetworkImage(
            imageUrl:
                'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1458152028i/27282454.jpg',
            fit: BoxFit.cover,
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
