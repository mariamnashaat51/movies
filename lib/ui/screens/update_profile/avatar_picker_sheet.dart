import 'package:flutter/material.dart';
import 'package:movies/core/app_assets.dart';
import 'package:movies/core/app_colors.dart';

class AvatarPickerSheet extends StatelessWidget {
  const AvatarPickerSheet({super.key, required this.selectedAvatar});

  final String selectedAvatar;

  static const List<String> _avatars = [
    AppAssets.profile1Image,
    AppAssets.profile2Image,
    AppAssets.profile3Image,
    AppAssets.profile4Image,
    AppAssets.profile5Image,
    AppAssets.profile6Image,
    AppAssets.profile7Image,
    AppAssets.profile8Image,
    AppAssets.profile9Image,
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        margin: const EdgeInsets.all(12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.blackColor,
          borderRadius: BorderRadius.circular(24),
        ),
        child: GridView.builder(
          shrinkWrap: true,
          itemCount: _avatars.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
           mainAxisSpacing: 16,
           crossAxisSpacing: 16,
          ),
          itemBuilder: (context, index) {
            final avatar = _avatars[index];

            return GestureDetector(
              onTap: () => Navigator.pop(context, avatar),
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: avatar == selectedAvatar
                      ? AppColors.mainLightColor
                      : AppColors.transparentColor,
                  border: Border.all(color: AppColors.mainAppColor),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Image.asset(avatar),
              ),
            );
          },
        ),
      ),
    );
  }
}