import 'package:dashflix/utils/colors.dart';
import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/extension/text.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:dashflix/utils/color_border_button.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:open_mail/open_mail.dart';
import 'package:open_mail_launcher/open_mail_launcher.dart' as MailLauncher;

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
                    Text('Feedback', style: inter700_20),
                    GestureDetector(
                      onTap: () => Get.back(),
                      child: Container(
                        width: 32,
                        height: 32,
                        color: Colors.transparent,
                        child: Image.asset(
                          'assets/images/utils/icon_close.png',
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              60.heightSpace(),

              //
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
                'If you have any questions or comments\n about our app, please write to us at',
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
                  onTap: () => didPressedMail(context),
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
                    Text('OR', style: inter500_12),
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
                  print('did pressed facebook');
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
              Text(
                'We will respond as soon as possible.',
                style: grayTextStyle,
              ),
              50.heightSpace(),
            ],
          ),
        ),
      ],
    );
  }

  // 點擊: 郵箱
  void didPressedMail(BuildContext context) async {
    // 嘗試拉起郵箱軟件
    var result = await OpenMail.openMailApp();

    // 異常: context 未掛載
    if (!context.mounted) {
      Fluttertoast.showToast(msg: 'Launch mail apps failed!');
      return;
    }

    // 異常: 沒有安裝任何郵箱軟件
    if (!result.didOpen && !result.canOpen) {
      showNoMailAppsDialog(context);
      return;
    }

    // 異常: 安裝了多個郵箱軟件
    if (!result.didOpen && result.canOpen) {
      showDialog(
        context: context,
        builder: (_) {
          return MailLauncher.MailAppPickerDialog(
            mailApps: result.options as List<MailLauncher.MailApp>,
          );
        },
      );
    }
  }

  void showNoMailAppsDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("No Mail Apps Found"),
          content: Text("There are no email apps installed on your device."),
          actions: [
            TextButton(
              child: Text("OK"),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ],
        );
      },
    );
  }

  TextStyle grayTextStyle = TextStyle(
    fontFamily: 'Inter',
    fontWeight: FontWeight.w500,
    fontSize: 14,
    color: Colors.white.withAlpha(128),
  );
}
