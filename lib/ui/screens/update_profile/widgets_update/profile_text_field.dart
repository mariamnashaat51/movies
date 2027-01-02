import 'package:flutter/material.dart';
import 'package:movies/core/app_colors.dart';
import 'package:movies/core/app_styles.dart';
import 'package:movies/ui/common/widget/custom_textField.dart';

class ProfileTextField extends StatelessWidget {
  const ProfileTextField({
    super.key,
    required this.controller,
    required this.icon,
    this.keyboardType,
    this.onValidator,
  });

  final TextEditingController controller;
  final IconData icon;
  final TextInputType? keyboardType;
  final String? Function(String?)? onValidator;

  @override
  Widget build(BuildContext context) {
    return CustomTextField(
      controller: controller,
      keyboardType: keyboardType,
      onValidator: onValidator,
      filled: true,
      fillColor: AppColors.blackColor,
      borderColor: AppColors.transparentColor,
      style: AppStyles.regular16White,
      prefixIcon: Icon(icon, color: AppColors.whiteColor),
    );
  }
}
// import 'package:flutter/material.dart';
// import 'package:movies/core/app_colors.dart';
// import 'package:movies/core/app_styles.dart';
// import 'package:movies/ui/common/widget/custom_textField.dart';
//
// class ProfileTextField extends StatelessWidget {
//   const ProfileTextField({
//     super.key,
//     required this.controller,
//     required this.icon,
//     this.keyboardType,
//   });
//
//   final TextEditingController controller;
//   final IconData icon;
//   final TextInputType? keyboardType;
//
//   @override
//   Widget build(BuildContext context) {
//     return CustomTextField(
//       controller: controller,
//       keyboardType: keyboardType,
//       filled: true,
//       fillColor: AppColors.blackColor,
//       borderColor: AppColors.transparentColor,
//       style: AppStyles.regular16White,
//       prefixIcon: Icon(icon, color: AppColors.whiteColor),
//     );
//   }
// }