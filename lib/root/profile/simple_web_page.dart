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
      body: SafeArea(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 12),
          child: Column(
            children: [
              DigiPlusNavigationBar(title, showRightClose: true),
              Expanded(
                child: ListView(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 14,
                      ),
                      decoration: BoxDecoration(
                        color: Color(0xFF292A30),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Html(
                        data: content,
                        style: {
                          "div": Style(color: Colors.white.withAlpha(128)),
                        },
                      ),
                      // child: Text.rich(textSpan),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
