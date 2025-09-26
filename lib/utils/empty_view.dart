import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:dashflix/utils/utils.dart';
import 'package:flutter/material.dart';

class EmptyView extends StatelessWidget {
  const EmptyView({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset('assets/images/utils/image_empty.png'),
        16.heightSpace(),
        Text(local(context).no_data, style: inter400_12),
      ],
    );
  }
}
