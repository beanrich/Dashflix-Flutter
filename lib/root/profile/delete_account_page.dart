import 'dart:async';

import 'package:dashflix/root/profile/background_top_image.dart';
import 'package:dashflix/utils/colors.dart';
import 'package:dashflix/utils/extension/double.dart';
import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/digiplus_widgets/navigation_bar.dart';
import 'package:dashflix/utils/color_border_button.dart';
import 'package:dashflix/utils/utils.dart';
import 'package:flutter/material.dart';

class DeleteAccountPage extends StatefulWidget {
  const DeleteAccountPage({super.key});

  @override
  DeleteAccountPageState createState() => DeleteAccountPageState();
}

class DeleteAccountPageState extends State<DeleteAccountPage> {
  int seconds = 7;
  Timer? timer;

  @override
  void initState() {
    super.initState();

    // 預設倒數 10 秒
    seconds = 10;
    timer = Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {
        seconds -= 1;
      });
      if (seconds <= 0) timer.cancel();
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    timer = null;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR_PRIMARY,
      body: Stack(
        children: [
          BackgroundTopImage(),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                DigiPlusNavigationBar(
                  local(context).delete_account,
                  showBack: true,
                ),
                16.heightSpace(),

                // 文本訊息
                Expanded(
                  child: ListView(
                    padding: EdgeInsets.zero,
                    children: [
                      Text(
                        'Account Deletion Guide\nDear User.\nHere is how to remove data from our App < Dashflix>,publish on Googleplay by Spicy Chili Technology Inc. You have the right to obtain deletion by us of Personal Data concerning you by deleting your Account via our “Account Deletion” tool available in the account management section in our homepage. In the event a user requests the deletion of personal information, it will be conducted under the supervision of the "Data Protection Officer". In case of possession of SNS Account, you have the right to obtain deletion via "Account Deletion" available in app.\nAs a result of deleting your Account, you will lose access to most Services, including the Account and App-Related Information linked to the Account, subscriptions to our App forums and the possibility to access other services you are using the Account for including but not limited to, all of your app related items, characters, and all remaining app credits on your account.\nImportant note: Any Virtual Goods you purchase from us are directly linked to the existence of your Account. If you decide to close your Account, you will lose any Virtual Goods accessible from that Account at the time of the termination and you will not be entitled to any refunds or compensation.\nGrace period. We will allow you to restore your Account during a minimum grace period of 45 (forty-five) days from the moment you request deletion of your Account. This functionality allows you not to lose various App-Related Information and other important information and options by mistake. During the suspension period, we will be able to finalize financial and other activities that you may have initiated before sending the Account deletion request.Complicated Account deletion. In some cases, deletion of your Account, and therefore Personal Data deletion, is complicated. In some cases, considering the complexity and number of the requests, the period for Personal Data erasure may be extended.\nInformation we retain. Upon expiry of the suspension period we will delete all Personal Data about you, except for the data that are required for our compliance with the requirements of applicable laws (e.g. tax and accounting requirements) or for our detection, investigation and prevention of cheating in the App. We will retain anonymous information after your Account has been closed. Information you have shared with others (e.g. through in-Apps chats, updates or group posts) will remain visible after you closed your account or deleted the information from your own profile or mailbox, and we do not control data that other Members copied out of our Services. Groups content associated with closed accounts will show an unknown user as the source. Your profile may continue to be displayed in the services of others (e.g. search engine results) until they refresh their cache.\nContact US\nIf you have any question,Please contact us throuth the “contact us” in app Or contact our email: dashflixcs@chili.ph',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w400,
                          fontSize: 12,
                          color: Colors.white.withAlpha(128),
                          height: 1.8,
                        ),
                      ),
                    ],
                  ),
                  // ),
                ),

                // 刪除按鈕
                16.heightSpace(),
                ColorBorderButton(
                  seconds > 0
                      ? local(context).delete_account_count(seconds)
                      : local(context).delete_account,
                  // isEnabled: seconds <= 0,
                  onTap: didPressedDelete,
                ),
                MediaQuery.of(context).padding.bottom.heightSpace(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // 點擊: 刪除
  void didPressedDelete() {
    // 防呆
    if (seconds > 0) return;

    print('didPressedDelete');
  }
}
