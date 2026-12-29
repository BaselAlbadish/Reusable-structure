import 'package:flutter/material.dart';

import 'tab_item.dart';
import 'tab_navigator.dart';

class App extends StatefulWidget {
  const App({super.key, required this.tabs});

  final List<TabItem> tabs;

  @override
  State<App> createState() => AppState();
}

class AppState extends State<App> {
  int _selected = 0;
  late final _navigatorKeys = List.generate(widget.tabs.length, (_) => GlobalKey<NavigatorState>());

  /// Back closes the page in the tab first, then goes to the first tab, then leaves the app.
  Future<void> _onBack(bool didPop, Object? result) async {
    if (didPop) return;
    if (await _navigatorKeys[_selected].currentState!.maybePop()) return;
    if (_selected != 0) setState(() => _selected = 0);
  }

  void _onTap(int index) {
    if (index == _selected) {
      _navigatorKeys[index].currentState!.popUntil((route) => route.isFirst);
    } else {
      setState(() => _selected = index);
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: _onBack,
      child: Scaffold(
        body: IndexedStack(
          index: _selected,
          children: [
            for (int i = 0; i < widget.tabs.length; i++)
              TabNavigator(navigatorKey: _navigatorKeys[i], page: widget.tabs[i].page),
          ],
        ),
        bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          currentIndex: _selected,
          onTap: _onTap,
          items: [
            for (final tab in widget.tabs) BottomNavigationBarItem(icon: Icon(tab.icon), label: tab.title),
          ],
        ),
      ),
    );
  }
}
