import 'package:flutter/material.dart';

class InboxProvider extends ChangeNotifier {
  //
  void didPressedAt(int index) {
    print('did pressed at $index');
  }
}
