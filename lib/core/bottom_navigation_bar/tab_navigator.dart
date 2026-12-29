import 'package:flutter/material.dart';

/// Every tab has its own navigator, so it keeps its pages when the user changes the tab.
class TabNavigator extends StatelessWidget {
  const TabNavigator({super.key, required this.navigatorKey, required this.page});

  final GlobalKey<NavigatorState> navigatorKey;
  final Widget page;

  @override
  Widget build(BuildContext context) {
    return Navigator(
      key: navigatorKey,
      onGenerateRoute: (settings) => MaterialPageRoute(builder: (_) => page),
    );
  }
}
