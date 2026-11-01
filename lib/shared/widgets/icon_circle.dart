import 'package:flutter/material.dart';

/// دايرة 72 فيها أيقونة (حالات الشاشات: ظرف، قفل، نجاح...).
class IconCircle extends StatelessWidget {
  const IconCircle({
    super.key,
    required this.icon,
    this.background,
    this.foreground,
    this.size = 72,
  });

  final IconData icon;
  final Color? background;
  final Color? foreground;
  final double size;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: background ?? scheme.primaryContainer,
      ),
      child: Icon(
        icon,
        size: 32,
        color: foreground ?? scheme.onPrimaryContainer,
      ),
    );
  }
}