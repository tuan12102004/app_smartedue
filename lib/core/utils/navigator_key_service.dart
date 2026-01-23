import 'package:flutter/material.dart';

class NavigatorKeyService {
  NavigatorKeyService._();
  
  static final NavigatorKeyService instance = NavigatorKeyService._();
  
  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  BuildContext? get context => navigatorKey.currentContext;
}
