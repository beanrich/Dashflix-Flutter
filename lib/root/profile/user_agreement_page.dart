import 'package:dashflix/utils/colors.dart';
import 'package:flutter/material.dart';

class UserAgreementPage extends StatelessWidget {
  const UserAgreementPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR_PRIMARY,
      body: SafeArea(child: Container(color: Colors.amber)),
    );
  }
}
