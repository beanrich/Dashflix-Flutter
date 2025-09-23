import 'package:dashflix/root/profile/background_top_image.dart';
import 'package:dashflix/utils/colors.dart';
import 'package:dashflix/utils/digiplus_widgets/navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';

class SimpleWebPage extends StatelessWidget {
  final String title;
  final String content;

  const SimpleWebPage(this.title, {super.key, required this.content});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR_PRIMARY,
      body: Stack(
        children: [
          BackgroundTopImage(),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12),
            child: Column(
              children: [
                DigiPlusNavigationBar(title, showBack: true),
                Expanded(
                  child: ListView(
                    padding: EdgeInsets.only(
                      bottom: MediaQuery.of(context).padding.bottom,
                    ),
                    children: [
                      Html(
                        data: content,
                        style: {
                          "div": Style(color: Colors.white.withAlpha(128)),
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
