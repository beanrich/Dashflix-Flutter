import 'package:flutter/material.dart';

class Size32Button extends StatelessWidget {
  final String assets;
  final Widget? child;
  final Function()? onTap;

  const Size32Button({super.key, this.assets = '', this.child, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 32,
        height: 32,
        color: Colors.transparent,
        alignment: Alignment.center,
        child: child ?? Image.asset(assets),
      ),
    );
  }
}
