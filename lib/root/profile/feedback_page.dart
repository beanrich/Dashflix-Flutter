import 'package:dashflix/utils/colors.dart';
import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/extension/text.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:dashflix/utils/navigation_bar.dart';
import 'package:dashflix/utils/property_declaration.dart';
import 'package:dashflix/utils/color_border_button.dart';
import 'package:flutter/material.dart';

class FeedbackPage extends StatelessWidget {
  FeedbackPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR_PRIMARY,
      body: SafeArea(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              //
              DigiPlusNavigationBar('Feedback', showRightClose: true),

              //
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    GradientText(
                      'WE WANT TO HEAR\nFROM YOU!!!',
                      style: interStyle(w900, 24),
                      gradient: LinearGradient(
                        colors: [
                          Color(0xFFA900E5),
                          Color(0xFF00DFA5),
                          Color(0xFF00DFA5),
                        ],
                        begin: AlignmentGeometry.topLeft,
                        end: AlignmentGeometry.bottomRight,
                      ),
                      textAlign: TextAlign.center,
                    ),

                    24.heightSpace(),
                    Text(
                      'If you have any questions or comments about our app, please write to us at',
                      style: grayTextStyle,
                      textAlign: TextAlign.center,
                    ),
                    24.heightSpace(),
                    ColorBorderButton(
                      'dashflix@spicychiliti.com',
                      onTap: () {
                        print('did pressed mail');
                      },
                    ),
                    24.heightSpace(),

                    Text(
                      'We will respond as soon as possible.',
                      style: grayTextStyle,
                    ),
                  ],
                ),
              ),

              //
              DigiPlusPropertyDeclaration(),
            ],
          ),
        ),
      ),
    );
  }

  TextStyle grayTextStyle = TextStyle(
    fontFamily: 'Inter',
    fontWeight: FontWeight.w500,
    fontSize: 14,
    color: Colors.white.withAlpha(128),
  );
}
