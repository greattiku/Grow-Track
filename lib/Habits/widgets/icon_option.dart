import 'package:flutter/material.dart';

class IconOption extends StatelessWidget {
  final IconData icon;
  final bool isSelected;
  final Color color;
  final double size;
  final EdgeInsetsGeometry padding;
  final VoidCallback onTap;

  const IconOption({
    super.key,
    required this.icon,
    required this.isSelected,
    required this.color,
    required this.onTap,
    this.size = 30,
    this.padding = const EdgeInsets.all(8),
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: padding,
        decoration: BoxDecoration(
          border: Border.all(
            color: isSelected ? Colors.blue : Theme.of(context).colorScheme.onSurface,
            width: isSelected ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: Icon(
            icon,
            size: size,
            color: color,
          ),
        ),
      ),
    );
  }
}
