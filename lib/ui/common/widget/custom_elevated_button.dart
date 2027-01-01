import 'package:flutter/material.dart';
import 'package:movies/core/app_colors.dart';

class CustomElevatedButton extends StatelessWidget {
  const CustomElevatedButton({
    super.key,
    required this.onPressed,
    required this.child,
    this.radius = 16,
    this.borderSideColor,
    this.backgroundColor,
    this.verticalPadding,
    this.horizontalPadding,
  });

  final VoidCallback onPressed;
  final Widget child;
  final double radius;
  final Color? borderSideColor;
  final Color? backgroundColor;
  final double? verticalPadding;
  final double? horizontalPadding;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(radius),
          side: BorderSide(
            width: 1,
            color: borderSideColor ?? AppColors.transparentColor,
          ),
        ),
        backgroundColor: backgroundColor ?? AppColors.mainAppColor,
        padding: EdgeInsets.symmetric(
          vertical: verticalPadding ?? 0,
          horizontal: horizontalPadding ?? 0,
        ),
      ),
      child: child,
    );
  }
}
