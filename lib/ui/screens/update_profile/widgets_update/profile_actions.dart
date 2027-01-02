import 'package:flutter/material.dart';
import 'package:movies/core/app_colors.dart';
import 'package:movies/core/app_styles.dart';
import 'package:movies/core/app_utils.dart';
import 'package:movies/ui/common/widget/custom_elevated_button.dart';

class ProfileActions extends StatelessWidget {
  const ProfileActions({
    super.key,
    required this.onDelete,
    required this.onUpdate,
  });

  final VoidCallback onDelete;
  final VoidCallback onUpdate;

  @override
  Widget build(BuildContext context) {
    final height = context.height;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: height * 0.018,
      children: [
        CustomElevatedButton(
          onPressed: onDelete,
          backgroundColor: AppColors.redColor,
          verticalPadding: height * 0.018,
          child: const Text('Delete Account', style: AppStyles.regular20White),
        ),
        CustomElevatedButton(
          onPressed: onUpdate,
          verticalPadding: height * 0.018,
          child: const Text('Update Data', style: AppStyles.regular20MainBlack),
        ),
      ],
    );
  }
}