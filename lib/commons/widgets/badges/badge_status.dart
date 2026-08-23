import 'package:flutter/material.dart';

class BadgeStatus extends StatelessWidget {
  final String status;
  final Color? color;
  final Color? textColor;
  final EdgeInsetsGeometry? padding;
  final TextStyle? textStyle;

  const BadgeStatus({
    super.key,
    required this.status,
    this.color,
    this.textColor,
    this.padding,
    this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    final badgeColor = color ?? Theme.of(context).colorScheme.primary;
    return Container(
      padding: padding ?? const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: badgeColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        status,
        style: (textStyle ?? Theme.of(context).textTheme.labelSmall)?.copyWith(
          color: textColor ?? Colors.white,
        ),
      ),
    );
  }
}
