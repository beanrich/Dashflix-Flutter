import 'dart:async';

import 'package:dashflix/manager/news_manager.dart';
import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:dashflix/utils/utils.dart';
import 'package:flutter/material.dart';

class HomeSearchBar extends StatefulWidget {
  final TextEditingController? controller;
  final Function? didPressed;
  final Function(String text)? didChangedKeyword;
  final Function? didPressedSearch;

  const HomeSearchBar({
    super.key,
    this.controller,
    this.didPressed,
    this.didChangedKeyword,
    this.didPressedSearch,
  });

  @override
  HomeSearchBarState createState() => HomeSearchBarState();
}

class HomeSearchBarState extends State<HomeSearchBar> {
  List<String> items = [];
  Timer? timer;
  TextEditingController ssss = TextEditingController();
  int index = 0;
  String? hintText;

  @override
  void initState() {
    super.initState();

    // 獲取所有的提示詞
    for (var item in searchHintItems) {
      items.add(item.categoryName);
    }

    // 開始輪播
    if (items.isNotEmpty) {
      startCarousel();
    } else {
      hintText = '';
    }
  }

  @override
  void dispose() {
    timer?.cancel();
    timer = null;
    super.dispose();
  }

  // 開始輪播
  void startCarousel() {
    timer = Timer.periodic(Duration(seconds: 3), (timer) {
      index += 1;
      if (index >= items.length) {
        index = 0;
      }
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      // onTap: () => readProvider.didPressedSearchBar(),
      onTap: () {
        print(444);
        timer?.cancel();
        hintText = items.isNotEmpty ? items[index] : '';

        //
        if (widget.didPressed != null) {
          widget.didPressed!();
        }
      },
      child: Container(
        height: 42,
        padding: EdgeInsets.symmetric(horizontal: 15),
        decoration: BoxDecoration(
          color: Color(0xFF404040).withAlpha(128),
          borderRadius: BorderRadius.circular(21),
        ),
        child: Row(
          children: [
            Expanded(
              child: widget.controller != null
                  ? TextField(
                      controller: widget.controller,
                      style: inter400_16,
                      decoration: InputDecoration(
                        hintText: hintText ?? items[index],
                        hintStyle: inter400_16_50,
                        border: InputBorder.none,
                      ),
                      textCapitalization: TextCapitalization.words,
                      onTap: () {
                        timer?.cancel();
                        hintText = items[index];
                      },
                      onChanged: (value) {
                        setState(() {});
                      },
                      onSubmitted: (value) {
                        if (widget.didChangedKeyword != null) {
                          widget.didChangedKeyword!(value);
                        }
                      },
                    )
                  : Text(
                      items.isNotEmpty ? items[index] : 'Search drama',
                      style: inter400_16_50,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
            ),
            16.widthSpace(),

            // GestureDetector()
            // Image.asset('assets/images/utils/icon_search_24.png'),
            widget.didPressed != null ||
                    (widget.controller != null &&
                        widget.controller!.text.isEmpty)
                ? GestureDetector(
                    // onTap: didPressedSearch,
                    onTap: () {
                      print(123);
                      if (widget.didPressedSearch != null) {
                        widget.didPressedSearch!();
                      }
                    },
                    child: Icon(Icons.search, color: Colors.white, size: 24),
                  )
                : GestureDetector(
                    onTap: () {
                      print(456);
                      if (widget.controller != null) {
                        widget.controller!.clear();
                      }
                    },
                    child: Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(Icons.clear, color: Colors.black, size: 18),
                    ),
                  ),
          ],
        ),
      ),
    );
  }
}
