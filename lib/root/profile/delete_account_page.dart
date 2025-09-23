import 'package:dashflix/utils/colors.dart';
import 'package:dashflix/utils/fonts.dart';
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
  bool isAgree = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR_PRIMARY,
      body: SafeArea(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              DigiPlusNavigationBar(
                local(context).delete_account,
                showRightClose: true,
              ),
              16.heightSpace(),

              // 文本訊息
              Expanded(
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 14, horizontal: 12),
                  decoration: BoxDecoration(
                    color: Color(0xFF292A30),
                    borderRadius: BorderRadius.circular(12),
                  ),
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
                ),
              ),

              // 同意/不同意提示訊息
              26.heightSpace(),
              initAgreeRow(),
              34.heightSpace(),

              // 刪除按鈕
              ColorBorderButton(
                local(context).delete_account,
                isEnabled: isAgree,
                onTap: didPressedDelete,
              ),
            ],
          ),
        ),
      ),
    );
  }

  // 同意/不同意提示訊息
  Widget initAgreeRow() {
    return GestureDetector(
      onTap: didPressedConfirm,
      child: Container(
        height: 36,
        color: Colors.transparent,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 16,
              height: 16,
              decoration: BoxDecoration(
                color: isAgree ? Color(0xFF0BE1AF) : Colors.transparent,
                borderRadius: BorderRadius.circular(1),
                border: BoxBorder.all(color: Color(0xFF0BE1AF), width: 1),
              ),
              child: isAgree
                  ? Icon(Icons.check, size: 12, color: COLOR_PRIMARY)
                  : null,
            ),
            12.widthSpace(),
            Text(local(context).delete_account_tip, style: inter400_10),
          ],
        ),
      ),
    );
  }

  // 點擊: 確認/取消確認
  void didPressedConfirm() {
    print('didPressedConfirm');
    setState(() {
      isAgree = !isAgree;
    });
  }

  // 點擊: 刪除
  void didPressedDelete() {
    print('didPressedDelete');
  }
}
