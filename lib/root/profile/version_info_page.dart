import 'package:dashflix/config.dart';
import 'package:dashflix/manager/news_manager.dart';
import 'package:dashflix/root/profile/background_top_image.dart';
import 'package:dashflix/utils/colors.dart';
import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:dashflix/utils/digiplus_widgets/digiplus_navigation_bar.dart';
import 'package:dashflix/utils/widgets/purple_gradient_button.dart';
import 'package:dashflix/utils/utils.dart';
import 'package:flutter/material.dart';

class VersionInfoPage extends StatefulWidget {
  const VersionInfoPage({super.key});

  @override
  VersionInfoPageState createState() => VersionInfoPageState();
}

class VersionInfoPageState extends State<VersionInfoPage> {
  bool isNeedUpdate = false;

  @override
  void initState() {
    super.initState();

    isNeedUpdate = updateModel.isNeedUpgrade();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR_PRIMARY,
      body: Stack(
        children: [
          // 背景圖
          BackgroundTopImage(),

          // 頂部導航
          DigiplusNavigationBar.push(local(context).version_info),

          // 中間內容
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset('assets/images/profile/icon_rocket.png'),
                24.heightSpace(),
                Text(
                  isNeedUpdate
                      ? '${local(context).upgrade_tip1(' ')}!'
                      : '${local(context).upgrade_tip2}!',
                  style: inter500_16,
                ),
                12.heightSpace(),
                Text('V${packageInfo.version}', style: inter500_14_50),
                46.heightSpace(),
                if (isNeedUpdate)
                  PurpleGradientButton(
                    width: 144,
                    height: 44,
                    text: local(context).update_now,
                    onTap: () => didPressedUpdate(),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // 點擊: 立即更新
  void didPressedUpdate() {
    print('didPressedUpdate');
    setState(() {
      isNeedUpdate = false;
    });
  }
}
