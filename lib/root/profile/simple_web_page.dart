// import 'dart:io';

// import 'package:dashflix/apis/interface.dart';
// import 'package:dashflix/manager/news_manager.dart';
import 'package:dashflix/utils/colors.dart';
// import 'package:dashflix/utils/fonts.dart';
import 'package:dashflix/utils/digiplus_widgets/navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
// import 'package:path_provider/path_provider.dart';

class SimpleWebPage extends StatelessWidget {
  String title;
  String content;

  SimpleWebPage(this.title, {super.key, required this.content});

  //   @override
  //   PrivacyPolicyPageState createState() => PrivacyPolicyPageState();
  // }

  // class PrivacyPolicyPageState extends State<PrivacyPolicyPage> {
  //   @override
  //   void initState() {
  //     super.initState(); // Always call super.initState() first

  //     // Initialize state variables
  //     // _currentMessage = widget.initialMessage;

  //     // Set up listeners, controllers, or fetch initial data
  //     // For example:
  //     // _animationController = AnimationController(vsync: this, duration: Duration(seconds: 1));
  //     // _streamSubscription = someStream.listen((data) => setState(() => _data = data));
  //   }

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
