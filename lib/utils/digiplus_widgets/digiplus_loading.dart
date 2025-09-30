// import 'dart:nativewrappers/_internal/vm/lib/async_patch.dart';

import 'dart:async';

import 'package:dashflix/utils/colors.dart';
import 'package:flutter/material.dart';

class DigiplusLoading extends StatefulWidget {
  const DigiplusLoading({super.key});

  @override
  DigiplusLoadingState createState() => DigiplusLoadingState();
}

class DigiplusLoadingState extends State<DigiplusLoading> {
  Timer? timer;
  int angle = 0;

  @override
  void initState() {
    super.initState();

    runAnimation();
  }

  @override
  void dispose() {
    timer?.cancel();
    timer = null;
    super.dispose();
  }

  // 運行動畫
  void runAnimation() {
    if (timer == null) {
      timer = Timer.periodic(Duration(milliseconds: 6), (timer) {
        setState(() {
          angle += 1;
        });
      });
    } else {
      timer?.cancel();
      timer = null;
      setState(() {
        angle = 0;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: runAnimation,
      child: SizedBox(
        width: 64,
        height: 64,
        child: Stack(
          children: [
            RotationTransition(
              turns: AlwaysStoppedAnimation(angle / 360),
              child: Image.asset(
                'assets/images/utils/icon_loading_colorful_68.png',
              ),
            ),

            Positioned.fill(
              child: Center(
                child: Container(
                  width: 36 + 6,
                  height: 36 + 6,
                  color: COLOR_PRIMARY,
                  alignment: Alignment.center,
                  child: Image.asset('assets/images/logo/logo_at.png'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
