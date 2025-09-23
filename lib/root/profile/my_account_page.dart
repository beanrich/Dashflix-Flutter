import 'package:dashflix/root/profile/dialog/activation_code_dialog.dart';
import 'package:dashflix/root/profile/my_account_provider.dart';
import 'package:dashflix/utils/colors.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/digiplus_widgets/navigation_bar.dart';
import 'package:dashflix/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

class MyAccountPage extends StatelessWidget {
  const MyAccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR_PRIMARY,
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            DigiPlusNavigationBar(
              local(context).my_account,
              showBack: true,
              rightWidget: GestureDetector(
                onTap: () {
                  Get.bottomSheet(ActivationCodeDialog());
                },
                child: Text(
                  local(context).activation_code,
                  style: interStyle(w400, 14, color: Color(0xFFB27CFF)),
                ),
              ),
            ),

            // 擁有的 Bonus 數量
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    21.heightSpace(),
                    Row(
                      children: [
                        Image.asset('assets/images/profile/icon_bonus_36.png'),
                        8.widthSpace(),
                        Text(
                          1000.formatThousandsPlaceholder(),
                          style: inter700_36,
                        ),
                      ],
                    ),
                  ],
                ),
                Column(
                  children: [
                    29.heightSpace(),
                    Image.asset('assets/images/profile/icon_bonus_88.png'),
                    23.heightSpace(),
                  ],
                ),
              ],
            ),

            //
            GestureDetector(
              onTap: () {
                context.read<MyAccountProvider>().didPressedTopUp();
              },
              child: Container(
                height: 40,
                decoration: BoxDecoration(
                  color: COLOR_SECONDARY,
                  borderRadius: BorderRadius.circular(20),
                ),
                alignment: Alignment.center,
                child: Text(local(context).top_up, style: inter700_16),
              ),
            ),
            24.heightSpace(),

            Column(
              children: [
                initCell(
                  local(context).top_up_history,
                  onTap: () {
                    context.read<MyAccountProvider>().didPressedTopUpHistory();
                  },
                ),
                initCell(
                  local(context).ep_unlock_history,
                  onTap: () {
                    context
                        .read<MyAccountProvider>()
                        .didPressedDramaUnlockHistory();
                  },
                ),
                initCell(
                  local(context).auto_unlock_history,
                  onTap: () {
                    context
                        .read<MyAccountProvider>()
                        .didPressedAutoLockHistory();
                  },
                ),
                initCell(
                  local(context).bonus_acquisition_history,
                  onTap: () {
                    context.read<MyAccountProvider>().didPressedBonusHistory();
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget initCell(String title, {Function()? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 48,
        color: Colors.transparent,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title, style: inter400_14),
            Image.asset('assets/images/utils/icon_arrow_forward_24.png'),
          ],
        ),
      ),
    );
  }
}
