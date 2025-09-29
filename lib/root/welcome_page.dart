import 'package:dashflix/root/welcome_provider.dart';
import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:dashflix/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    var provider = context.watch<WelcomeProvider>();
    var percentage = provider.stepCount / provider.stepTotal;

    // 預加載，降低展示延遲
    precacheImage(AssetImage('assets/images/signin/ad_phone.png'), context);

    // 設備登錄、預加載數據
    context.read<WelcomeProvider>().preloadData(context);

    return AnnotatedRegion(
      value: SystemUiOverlayStyle.light, // 狀態列改為白色
      child: Scaffold(
        body: Stack(
          children: [
            Positioned(
              left: 0,
              top: 0,
              right: 0,
              bottom: 0,
              child: Image.asset(
                'assets/images/welcome/welcome.png',
                fit: BoxFit.fill,
              ),
            ),
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset('assets/images/logo/logo_horizontal.png'),
                  24.heightSpace(),
                  Text(local(context).loading, style: inter400_12),
                  8.heightSpace(),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(2),
                    ),
                    clipBehavior: Clip.hardEdge,
                    child: Stack(
                      children: [
                        Container(
                          width: 144,
                          height: 4,
                          color: Colors.white.withAlpha(128),
                        ),
                        Container(
                          width: percentage.toDouble() * 144,
                          height: 4,
                          color: Colors.white,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
