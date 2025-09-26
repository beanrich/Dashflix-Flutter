import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:open_mail/open_mail.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:open_mail_launcher/open_mail_launcher.dart' as MailLauncher;

class FeedbackProvider extends ChangeNotifier {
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

  // 顯示: 沒有安裝任何郵箱軟件彈窗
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

  // 點擊: Facebook 粉絲團
  void didPressedFacebookFanClub() async {
    var url =
        'https://www.facebook.com/people/Dashflix-Good-Short-Dramas/61571088630405/';
    var uri = Uri.parse(url);

    if (await canLaunchUrl(uri)) {
      launchUrl(uri);
    } else {
      Fluttertoast.showToast(msg: 'Link error!');
    }
  }
}
