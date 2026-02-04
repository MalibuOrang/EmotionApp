import 'package:flutter/material.dart';

class ShadowContainer extends StatelessWidget {
  final Widget child;
  final double? width;
  final double? height;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final Color backgroundColor;
  final double borderRadius;
  final BoxBorder? border;
  final Color shadowColor;
  final Offset shadowOffset;
  final double shadowBlur;
  final double shadowSpread;

  const ShadowContainer({
    super.key,
    required this.child,
    required this.backgroundColor,
    required this.borderRadius,
    required this.shadowColor,
    required this.shadowOffset,
    required this.shadowBlur,
    required this.shadowSpread,
    this.width,
    this.height,
    this.padding,
    this.margin,
    this.border,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      padding: padding,
      margin: margin,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(borderRadius),
        border: border,
        boxShadow: [
          BoxShadow(
            color: shadowColor,
            offset: shadowOffset,
            blurRadius: shadowBlur,
            spreadRadius: shadowSpread,
          ),
        ],
      ),
      child: child,
    );
  }
}
