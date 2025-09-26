import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:dashflix/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

// 彈窗: 訂閱成功
class SubscriptionSuccessDialog extends StatelessWidget {
  const SubscriptionSuccessDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GestureDetector(
        onTap: () => Get.back(),
        child: Container(
          color: Colors.black.withAlpha(128),
          alignment: Alignment.center,
          child: Container(
            width: 338,
            height: 240,
            color: Colors.red,
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 24),
            child: Column(
              children: [
                Text(local(context).congratulations, style: inter900_24),
                20.heightSpace(),
                Text(
                  '${local(context).subscription_success_tip} 03/27, 2025',
                  style: inter500_14,
                  textAlign: TextAlign.center,
                ),
                16.heightSpace(),
                Container(
                  height: 40,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFF5718CC), Color(0xFF9459FF)],
                      begin: AlignmentGeometry.centerLeft,
                      end: AlignmentGeometry.centerRight,
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  alignment: Alignment.center,
                  child: Text(local(context).confirm, style: inter500_14),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
