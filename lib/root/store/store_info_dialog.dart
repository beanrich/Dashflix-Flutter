import 'package:dashflix/utils/extension/double.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:dashflix/utils/size_32_button.dart';
import 'package:dashflix/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class StoreInfoDialog extends StatelessWidget {
  const StoreInfoDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Color(0xFF1C1D21),
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          SizedBox(
            height: 48,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(local(context).information, style: inter700_20),
                Size32Button(
                  assets: 'assets/images/utils/icon_close.png',
                  onTap: () => Get.back(),
                ),
              ],
            ),
          ),
          Text(
            'datadatadatadatadatadatadatadatadatadatadatadatadatadatadatadatadatadatadatadatadatadatadatadatadatadatadatadatadatadatadatadatadatadatadatadatadatadatadatadatadata',
            style: inter400_14_50,
          ),
          MediaQuery.of(context).padding.bottom.heightSpace(),
        ],
      ),
    );
  }
}
