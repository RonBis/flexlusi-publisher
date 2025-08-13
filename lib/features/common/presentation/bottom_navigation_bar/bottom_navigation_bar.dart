import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'bottom_navigation_fab.dart';
import 'bottom_navigation_tab.dart';

class MBottomNavigationBar extends StatefulWidget {
  const MBottomNavigationBar({
    super.key,
    required this.tabs,
    required this.selectedIndex,
    required this.onTabChange,
  });

  final List<BottomNavigationTab> tabs;
  final int selectedIndex;
  final ValueChanged<int> onTabChange;

  @override
  State<MBottomNavigationBar> createState() => _MBottomNavigationBarState();
}

class _MBottomNavigationBarState extends State<MBottomNavigationBar> {
  @override
  Widget build(BuildContext context) {
    final fabProvider = context.watch<BottomNavigationFabProvider>();

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: 8,
      children: [
        Container(
          height: 62, // got from inspector
          decoration: BoxDecoration(
            color: Colors.grey.shade900,
            borderRadius: BorderRadius.circular(48),
          ),
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 18),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            spacing: 20,
            children: widget.tabs
                .asMap()
                .entries
                .map(
                  (e) => MBottomNavigationTab(
                    label: e.value.label,
                    icon: e.value.icon,
                    isSelected: e.key == widget.selectedIndex,
                    onSelect: () => widget.onTabChange(e.key),
                  ),
                )
                .toList(growable: false),
          ),
        ),

        // FAB
        if (fabProvider.fab != null)
          Container(
            height: 62, // got from inspector
            decoration: BoxDecoration(
              color: Colors.grey.shade900,
              borderRadius: BorderRadius.circular(22),
            ),
            child: Center(child: fabProvider.fab),
          ),
      ],
    );
  }
}
