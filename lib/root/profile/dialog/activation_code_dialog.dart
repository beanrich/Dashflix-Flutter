import 'package:dashflix/utils/extension/double.dart';
import 'package:dashflix/utils/extension/int.dart';
import 'package:dashflix/utils/fonts.dart';
import 'package:dashflix/utils/widgets/size_32_button.dart';
import 'package:dashflix/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/route_manager.dart';

class ActivationCodeDialog extends StatefulWidget {
  final Function(String text)? didPressedSubmit;

  const ActivationCodeDialog({super.key, this.didPressedSubmit});

  @override
  ActivationCodeDialogState createState() => ActivationCodeDialogState();
}

class ActivationCodeDialogState extends State<ActivationCodeDialog> {
  var textEditingController = TextEditingController();
  bool isAllowed = false;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        decoration: BoxDecoration(
          color: Color(0xFF1C1D21),
          borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            10.heightSpace(),
            Container(
              height: 48,
              padding: EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(local(context).activation_code, style: inter500_20),
                  Size32Button(
                    assets: 'assets/images/utils/icon_close.png',
                    onTap: () => Get.back(),
                  ),
                ],
              ),
            ),
            7.heightSpace(),

            Image.asset('assets/images/profile/icon_bonus_83.png'),
            4.heightSpace(),
            Container(
              height: 44,
              margin: EdgeInsets.symmetric(horizontal: 24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(22),
              ),
              child: TextField(
                controller: textEditingController,
                decoration: InputDecoration(
                  hintText: local(context).activation_code_tip,
                  hintStyle: interStyle(w400, 12, color: Color(0xFFB4B4B4)),
                  border: InputBorder.none,
                  counterText: '',
                ),
                textAlign: TextAlign.center,
                style: interStyle(w400, 12, color: Colors.black),
                keyboardType: TextInputType.text,
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z0-9]')),
                ],
                maxLength: 8,
                textCapitalization: TextCapitalization.none,
                onChanged: (value) {
                  setState(() {
                    isAllowed = value.length == 8;
                  });

                  textEditingController.text = value.toLowerCase();
                },
              ),
            ),
            12.heightSpace(),
            GestureDetector(
              onTap: () {
                if (!isAllowed) return;

                String text = textEditingController.text;
                if (widget.didPressedSubmit != null) {
                  widget.didPressedSubmit!(text);
                }
              },
              child: Opacity(
                opacity: isAllowed ? 1.0 : 0.5,
                child: Container(
                  height: 44,
                  margin: EdgeInsets.symmetric(horizontal: 24),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFF5718CC), Color(0xFF9459FF)],
                      begin: AlignmentGeometry.centerLeft,
                      end: AlignmentGeometry.centerRight,
                    ),
                    borderRadius: BorderRadius.circular(22),
                  ),
                  alignment: Alignment.center,
                  child: Text(local(context).submit, style: inter700_16),
                ),
              ),
            ),
            24.heightSpace(),
          ],
        ),
      ),
    );
  }
}
