import 'package:dashflix/utils/colors.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:dashflix/utils/extension/double.dart';
import 'package:dashflix/utils/extension/int.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR_PRIMARY,
      body: Column(
        children: [
          MediaQuery.of(context).padding.top.heightSpace(),

          // 搜索條
          initSearchView(),

          12.heightSpace(),

          //
          Container(height: 50, color: Colors.red),
        ],
      ),
    );
  }

  // 頂部: Logo + 搜索條
  Widget initSearchView() {
    return SizedBox(
      height: 48,
      child: Row(
        mainAxisSize: MainAxisSize.max,
        children: [
          Image.asset('assets/images/logo/logo_horizontal.png'),
          15.widthSpace(),
          GestureDetector(
            onTap: () {
              print('did pressed search bar');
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
                  Text(
                    'Search Drama, Actor ...',
                    style: interStyle(
                      w400,
                      16,
                      color: Colors.white.withAlpha(128),
                    ),
                  ),
                  16.widthSpace(),
                  Image.asset('assets/images/utils/icon_search_24.png'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
