import 'package:flutter/material.dart';

class BottomNavigationTab {
  final String label;
  final IconData icon;

  const BottomNavigationTab({required this.label, required this.icon});
}

class MBottomNavigationTab extends StatelessWidget {
  const MBottomNavigationTab({
    super.key,
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.onSelect,
  });

  final String label;
  final IconData icon;
  final bool isSelected;
  final void Function() onSelect;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onSelect,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        spacing: 1,
        children: [
          TweenAnimationBuilder(
            tween: ColorTween(
              begin: isSelected ? Colors.grey.shade500 : Colors.grey.shade200,
              end: isSelected ? Colors.grey.shade200 : Colors.grey.shade500,
            ),
            duration: const Duration(milliseconds: 150),
            builder: (_, color, _) => Icon(icon, color: color),
          ),
          TweenAnimationBuilder(
            tween: ColorTween(
              begin: isSelected ? Colors.grey.shade500 : Colors.grey.shade200,
              end: isSelected ? Colors.grey.shade200 : Colors.grey.shade500,
            ),
            duration: const Duration(milliseconds: 150),
            builder: (_, color, _) => Text(
              label,
              style: TextStyle(
                color: color,
                fontSize: Theme.of(context).textTheme.bodySmall!.fontSize,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
