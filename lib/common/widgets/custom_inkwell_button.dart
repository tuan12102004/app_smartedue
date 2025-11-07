import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomInkwellButton extends StatelessWidget {
  final IconData icon;
  final double size;
  final Color color;
  final VoidCallback onTap;
  final EdgeInsets? padding;
  final ShapeBorder? shape;
  final Color? backgroundColor;

  const CustomInkwellButton({
    super.key,
    required this.icon,
    required this.size,
    required this.color,
    required this.onTap,
    this.padding,
    this.shape,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: backgroundColor ?? Colors.transparent,
      shape: shape ?? CircleBorder(),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        customBorder: shape ?? CircleBorder(),
        onTap: onTap,
        child: Padding(
          padding: padding ?? EdgeInsets.all(2.r),
          child: Icon(icon, size: size, color: color),
        ),
      ),
    );
  }
}
