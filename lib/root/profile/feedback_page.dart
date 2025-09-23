import 'package:dashflix/root/profile/feedback_provider.dart';
import 'package:dashflix/utils/colors.dart';
import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/extension/text.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:dashflix/utils/color_border_button.dart';
import 'package:dashflix/utils/size_32_button.dart';
import 'package:dashflix/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

class FeedbackPage extends StatelessWidget {
  FeedbackPage({super.key});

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
                height: 48,
                padding: EdgeInsets.symmetric(horizontal: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(local(context).feedback, style: inter700_20),
                    Size32Button(
                      assets: 'assets/images/utils/icon_close.png',
                      onTap: () => Get.back(),
                    ),
                  ],
                ),
              ),
              60.heightSpace(),

              //
              GradientText(
                local(context).feedback_tip1,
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
                height: 14,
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

  TextStyle grayTextStyle = TextStyle(
    fontFamily: 'Inter',
    fontWeight: FontWeight.w500,
    fontSize: 14,
    color: Colors.white.withAlpha(128),
  );
}
