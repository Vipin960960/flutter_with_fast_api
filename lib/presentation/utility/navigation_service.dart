import 'package:flutter/material.dart';

class NavigationService {
  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();

  static BuildContext? get context => navigatorKey.currentContext;

  static Future<dynamic>? navigateTo(Widget screen) {
    return navigatorKey.currentState?.push(
      MaterialPageRoute(builder: (context) => screen),
    );
  }

  static void popUntil(route) {
    Navigator.popUntil(context!, ModalRoute.withName(route));
  }
}
