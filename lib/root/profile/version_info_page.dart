import 'package:dashflix/config.dart';
import 'package:dashflix/root/profile/background_top_image.dart';
import 'package:dashflix/utils/colors.dart';
import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:dashflix/utils/digiplus_widgets/navigation_bar.dart';
import 'package:dashflix/utils/digiplus_widgets/property_declaration.dart';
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
            child: DigiPlusNavigationBar(
              local(context).version_info,
              showBack: true,
            ),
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
                  GestureDetector(
                    onTap: () => didPressedUpdate(),
                    child: Container(
                      width: 288,
                      height: 44,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(22),
                        gradient: LinearGradient(
                          colors: [Color(0xFF5718CC), Color(0xFF9459FF)],
                          begin: AlignmentGeometry.centerLeft,
                          end: AlignmentGeometry.centerRight,
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        local(context).upgrade_now,
                        style: inter500_14,
                      ),
                    ),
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
