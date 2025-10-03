import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:dashflix/utils/utils.dart';
import 'package:dashflix/utils/widgets/alert_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

// 彈窗: 訂閱成功
class SubscriptionSuccessDialog extends StatelessWidget {
  final String packageName; // 套餐名稱
  final String dueDate; // 到期日期

  const SubscriptionSuccessDialog({
    super.key,
    required this.packageName,
    required this.dueDate,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 338,
        height: 240,
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
        clipBehavior: Clip.hardEdge,
        child: Container(
          padding: EdgeInsets.all(1),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF9911E0), Color(0xFF4464C4), Color(0xFF0BE1AF)],
              begin: AlignmentGeometry.topLeft,
              end: AlignmentGeometry.bottomRight,
            ),
          ),
          child: Stack(
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                ),
                clipBehavior: Clip.hardEdge,
                child: Image.asset(
                  'assets/images/store/background_bonus.png',
                  width: 338,
                  height: 240,
                  fit: BoxFit.cover,
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 24),
                child: Column(
                  children: [
                    Text(local(context).congratulations, style: inter900_24),
                    20.heightSpace(),
                    AlertText(
                      '${local(context).subscription_success_tip(packageName)} $dueDate',
                      style: inter500_14,
                      textAlign: TextAlign.center,
                    ),
                    Spacer(),
                    GestureDetector(
                      onTap: () => Get.back(),
                      child: Container(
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
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
