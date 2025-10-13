import 'package:flutter/material.dart';

final BuildContext globalContext =
    NavigationService.navigatorKey.currentContext!;

class NavigationService {
  static GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
}
