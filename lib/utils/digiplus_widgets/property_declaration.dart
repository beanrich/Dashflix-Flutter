import 'package:dashflix/utils/colors.dart';
import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/utils.dart';
import 'package:flutter/material.dart';

// App 版權宣告
class DigiplusPropertyDeclaration extends StatelessWidget {
  const DigiplusPropertyDeclaration({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            'Dashflix',
            style: TextStyle(
              color: COLOR_SECONDARY,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
          Text(
            '@Dashflix ${local(context).all_rights_reserved}',
            style: TextStyle(color: COLOR_ACCENT, fontSize: 10),
          ),
          16.heightSpace(),
        ],
      ),
    );
  }
}
