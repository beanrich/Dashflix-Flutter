import 'package:dashflix/root/profile/feedback/feedback_provider.dart';
import 'package:dashflix/utils/colors.dart';
import 'package:dashflix/utils/digiplus_widgets/digiplus_navigation_bar.dart';
import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/extension/text.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:dashflix/utils/widgets/color_border_button.dart';
import 'package:dashflix/utils/widgets/gradient_text.dart';
import 'package:dashflix/utils/widgets/size_32_button.dart';
import 'package:dashflix/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

class FeedbackPage extends StatelessWidget {
  FeedbackPage({super.key});

  final TextStyle grayTextStyle = TextStyle(
    fontFamily: 'Inter',
    fontWeight: FontWeight.w500,
    fontSize: 14,
    color: Colors.white.withAlpha(128),
  );

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Container(
          decoration: BoxDecoration(
            color: COLOR_PRIMARY,
            borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
          ),
          child: Column(
            children: [
              //
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12),
                child: DigiplusNavigationBar.pop(
                  local(context).feedback,
                  titleTextStyle: inter700_20,
                ),
              ),
              60.heightSpace(),

              //
              DigiplusGradientText(
                local(context).feedback_tip1,
                textAlign: TextAlign.center,
              ),
              24.heightSpace(),
              Text(
                local(context).feedback_tip2,
                style: grayTextStyle,
                textAlign: TextAlign.center,
              ),
              24.heightSpace(),
              SizedBox(
                width: 256,
                height: 40,
                child: ColorBorderButton(
                  'dashflix@spicychiliti.com',
                  titleTextStyle: inter400_14,
                  onTap: () {
                    context.read<FeedbackProvider>().didPressedMail(context);
                  },
                ),
              ),
              16.heightSpace(),
              SizedBox(
                width: 256,
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 1,
                        color: Colors.white.withAlpha(30),
                      ),
                    ),
                    12.widthSpace(),
                    Text(local(context).or, style: inter500_12),
                    12.widthSpace(),
                    Expanded(
                      child: Container(
                        height: 1,
                        color: Colors.white.withAlpha(30),
                      ),
                    ),
                  ],
                ),
              ),
              16.heightSpace(),
              GestureDetector(
                onTap: () {
                  context.read<FeedbackProvider>().didPressedFacebookFanClub();
                },
                child: SizedBox(
                  width: 256,
                  height: 40,
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border.all(width: 1, color: Color(0xFF1877F2)),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          'assets/images/profile/icon_facebook_18.png',
                        ),
                        8.widthSpace(),
                        Text(
                          "Dashflix's Facebook",
                          style: interStyle(w400, 14, color: Color(0xFF1877F2)),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              24.heightSpace(),
              Text(local(context).feedback_tip3, style: grayTextStyle),
              50.heightSpace(),
            ],
          ),
        ),
      ],
    );
  }
}
