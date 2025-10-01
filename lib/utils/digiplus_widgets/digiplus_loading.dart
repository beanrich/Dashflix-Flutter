import 'dart:async';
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
    timer = Timer.periodic(Duration(milliseconds: 6), (timer) {
      setState(() {
        angle += 1;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 68,
      height: 68,
      child: Stack(
        children: [
          // 旋轉的圓環
          RotationTransition(
            turns: AlwaysStoppedAnimation(angle / 360),
            child: Image.asset('assets/images/utils/icon_ring_68.png'),
          ),

          // 中間白色 Logo
          Center(child: Image.asset('assets/images/logo/logo_at.png')),
        ],
      ),
    );
  }
}
