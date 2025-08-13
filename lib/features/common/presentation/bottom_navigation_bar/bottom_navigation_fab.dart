import 'package:flutter/material.dart';

class BottomNavigationFab extends StatelessWidget {
  const BottomNavigationFab({super.key, required this.child, this.onPressed});

  final Widget child;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: child,
      ),
    );
  }
}

class BottomNavigationFabProvider extends ChangeNotifier {
  Widget? _fab;

  Widget? get fab => _fab;

  void setFab(Widget? fab) {
    _fab = fab;
    notifyListeners();
  }

  void clearFab() {
    _fab = null;
    notifyListeners();
  }
}
