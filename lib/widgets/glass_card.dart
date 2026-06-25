import 'dart:ui';
import 'package:flutter/material.dart';

class GlassCard extends StatelessWidget {
  final Widget child;
  final double width;
  final double? height;
  final EdgeInsetsGeometry? padding;
  final BorderRadiusGeometry? borderRadius;
  final VoidCallback? onTap;
  final bool interactive;
  final double opacity;
  final bool level2; // Simulates the inner rim light

  const GlassCard({
    super.key,
    required this.child,
    this.width = double.infinity,
    this.height,
    this.padding,
    this.borderRadius,
    this.onTap,
    this.interactive = false,
    this.opacity = 1.0,
    this.level2 = false,
  });

  @override
  Widget build(BuildContext context) {
    final defaultBorderRadius = BorderRadius.circular(12.0); // .rounded-xl

    Widget card = Container(
      width: width,
      height: height,
      padding: padding,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05 * opacity),
        borderRadius: borderRadius ?? defaultBorderRadius,
        border: Border.all(
          color: Colors.white.withOpacity(0.12 * opacity),
          width: 1,
        ),
        boxShadow: level2
            ? [
                BoxShadow(
                  color: Colors.white.withOpacity(0.15),
                  offset: const Offset(0.5, 0.5),
                  blurRadius: 0,
                  spreadRadius: 0,
                  blurStyle: BlurStyle.inner,
                ),
              ]
            : [
                BoxShadow(
                  color: Colors.white.withOpacity(0.1),
                  offset: const Offset(0, 1),
                  blurRadius: 1,
                  spreadRadius: 0,
                  blurStyle: BlurStyle.inner,
                )
              ],
      ),
      child: child,
    );

    if (interactive || onTap != null) {
      card = InkWell(
        onTap: onTap,
        borderRadius: (borderRadius ?? defaultBorderRadius) as BorderRadius,
        splashColor: Colors.white.withOpacity(0.08),
        highlightColor: Colors.white.withOpacity(0.08),
        child: card,
      );
    }

    return ClipRRect(
      borderRadius: borderRadius ?? defaultBorderRadius,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
        child: card,
      ),
    );
  }
}
