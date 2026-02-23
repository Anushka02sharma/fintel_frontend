import 'package:flutter/material.dart';

class GlassCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final Color? color;

  const GlassCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(24),
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: color ?? (isDark ? const Color(0xFF1E293B) : Colors.white),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.black.withValues(alpha: 0.05),
        ),
        boxShadow: [
          BoxShadow(
            color: color?.withValues(alpha: 0.25) ?? (isDark ? Colors.black.withValues(alpha: 0.2) : const Color(0xFF196EE6).withValues(alpha: 0.04)),
            blurRadius: 24,
            spreadRadius: isDark ? 0 : 2,
            offset: const Offset(0, 12),
          ),
          if (!isDark && color == null)
             const BoxShadow(
               color: Color(0x05000000),
               blurRadius: 10,
               offset: Offset(0, 4),
             )
        ],
      ),
      child: child,
    );
  }
}
