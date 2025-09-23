import 'package:flutter/material.dart';

class BackgroundTopImage extends StatelessWidget {
  const BackgroundTopImage({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: Image.asset(
        'assets/images/profile/background_top.png',
        fit: BoxFit.contain,
      ),
    );
  }
}
