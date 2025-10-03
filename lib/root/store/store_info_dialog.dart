import 'package:dashflix/utils/digiplus_widgets/digiplus_navigation_bar.dart';
import 'package:dashflix/utils/extension/double.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:dashflix/utils/widgets/size_32_button.dart';
import 'package:dashflix/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class StoreInfoDialog extends StatelessWidget {
  const StoreInfoDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Color(0xFF1C1D21),
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          DigiplusNavigationBar.pop(
            local(context).information,
            titleTextStyle: inter700_20,
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              '''
1. To secure your digital assets on Dashflix, we advise purchasing coins while logged in with your FB or Google account.
2. After successful subscription, you can watch all episodes for free during the subscription period.
3. During the subscription period, you will have unlimited access to all the series on Dashflix.
4. The subscription fee will be automatically deducted from the selected payment channel at the beginning of each subscription period, Your subscription will automatically renew for the same plan at the same price until you cancel it in the Google Play.
5. lf you need to cancel your subscription, please go to[Google Play]/[Account]/[Payment &Subscription]/[Subscription] to cancel your subscription at least 24 hours before the end of the current subscription period.
6. lf you have any other questions, please go to[Profile]/[Feedback] to get relevant help.''',
              style: inter400_14_50,
            ),
          ),
          MediaQuery.of(context).padding.bottom.heightSpace(),
        ],
      ),
    );
  }
}
