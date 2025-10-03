import 'package:dashflix/models/user_provider.dart';
import 'package:dashflix/root/profile/dialog/activation_code_dialog.dart';
import 'package:dashflix/root/profile/my_account/my_account_provider.dart';
import 'package:dashflix/utils/colors.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/digiplus_widgets/digiplus_navigation_bar.dart';
import 'package:dashflix/utils/widgets/purple_gradient_button.dart';
import 'package:dashflix/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

class MyAccountPage extends StatelessWidget {
  const MyAccountPage({super.key});

  MyAccountProvider readProvider(BuildContext context) =>
      context.read<MyAccountProvider>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR_PRIMARY,
      body: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // 頂部導航
          DigiplusNavigationBar.push(
            local(context).my_account,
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
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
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
                            Image.asset(
                              'assets/images/profile/icon_bonus_36.png',
                            ),
                            8.widthSpace(),
                            Text(
                              userWatchProvider(
                                context,
                              ).bonus.formatThousandsPlaceholder(),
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

                // 充值按鈕
                PurpleGradientButton(
                  height: 40,
                  text: local(context).top_up,
                  textStyle: inter700_16,
                  onTap: () => readProvider(context).didPressedTopUp(),
                ),
                24.heightSpace(),

                // 下方功能列表
                Column(
                  children: [
                    initCell(
                      local(context).top_up_history,
                      onTap: () =>
                          readProvider(context).didPressedTopUpHistory(),
                    ),
                    initCell(
                      local(context).ep_unlock_history,
                      onTap: () => readProvider(
                        context,
                      ).didPressedEpisodeUnlockHistory(),
                    ),
                    initCell(
                      local(context).auto_unlock_history,
                      onTap: () =>
                          readProvider(context).didPressedAutoUnlockHistory(),
                    ),
                    initCell(
                      local(context).bonus_acquisition_history,
                      onTap: () =>
                          readProvider(context).didPressedBonusHistory(),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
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
