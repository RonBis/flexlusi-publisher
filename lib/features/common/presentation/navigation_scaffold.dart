import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'bottom_navigation_bar/bottom_navigation_bar.dart';
import 'bottom_navigation_bar/bottom_navigation_tab.dart';

class NavigationScaffold extends StatelessWidget {
  const NavigationScaffold({super.key, required this.navShell});

  final StatefulNavigationShell navShell;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          navShell,
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: MBottomNavigationBar(
                selectedIndex: navShell.currentIndex,
                onTabChange: (index) => navShell.goBranch(index),
                tabs: [
                  BottomNavigationTab(label: 'Gallery', icon: Icons.image_outlined),
                  // BottomNavigationTab(label: 'Music', icon: Icons.music_note_outlined),
                  // BottomNavigationTab(label: 'Magazine', icon: Icons.newspaper_outlined),
                  BottomNavigationTab(label: 'Settings', icon: Icons.settings_outlined),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
