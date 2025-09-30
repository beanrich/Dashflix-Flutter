import 'package:dashflix/config.dart';
import 'package:dashflix/root/profile/background_top_image.dart';
import 'package:dashflix/utils/colors.dart';
import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:dashflix/utils/digiplus_widgets/digiplus_navigation_bar.dart';
import 'package:dashflix/utils/digiplus_widgets/property_declaration.dart';
import 'package:dashflix/utils/widgets/purple_gradient_button.dart';
import 'package:dashflix/utils/utils.dart';
import 'package:flutter/material.dart';

class VersionInfoPage extends StatefulWidget {
  const VersionInfoPage({super.key});

  @override
  VersionInfoPageState createState() => VersionInfoPageState();
}

class VersionInfoPageState extends State<VersionInfoPage> {
  bool isNeedUpdate = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.red,
      body: Stack(
        children: [
          // 背景圖
          // BackgroundTopImage(),

          // 頂部導航
          Container(
            padding: EdgeInsets.only(left: 12),
            child: DigiplusNavigationBar.push(local(context).version_info),
          ),

          // 中間內容
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset('assets/images/profile/icon_rocket.png'),
                24.heightSpace(),
                Text(
                  isNeedUpdate
                      ? '${local(context).upgrade_tip1}!'
                      : '${local(context).upgrade_tip2}!',
                  style: inter500_16,
                ),
                12.heightSpace(),
                Text('V$APP_VERSION', style: inter500_14_50),
                46.heightSpace(),
                if (isNeedUpdate)
                  PurpleGradientButton(
                    width: 288,
                    height: 44,
                    text: local(context).go_on,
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
