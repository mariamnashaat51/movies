import 'package:flutter/material.dart';
import 'package:movies/core/app_assets.dart';
import 'package:movies/core/app_colors.dart';
import 'package:movies/core/app_styles.dart';
import 'package:movies/core/app_utils.dart';
import 'package:movies/ui/common/widget/custom_elevated_button.dart';
import '../../common/widget/custom_textField.dart';
import 'avatar_picker_sheet.dart';

class UpdateProfileScreen extends StatefulWidget {
  const UpdateProfileScreen({super.key});

  @override
  State<UpdateProfileScreen> createState() => _UpdateProfileScreenState();
}

class _UpdateProfileScreenState extends State<UpdateProfileScreen> {
  final nameController = TextEditingController(text: 'John Safwat');
  final phoneController = TextEditingController(text: '01200000000');

  String selectedAvatar = AppAssets.profile1Image;

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  Future<void> _pickAvatar() async {
    final avatar = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.transparentColor,
      builder: (context) => AvatarPickerSheet(selectedAvatar: selectedAvatar),
    );

    if (avatar != null && mounted) {
      setState(() => selectedAvatar = avatar);
    }
  }

  @override
  Widget build(BuildContext context) {
    final height = context.height;

    return Scaffold(
      backgroundColor: AppColors.mainDarkColor,
      appBar: AppBar(
        backgroundColor: AppColors.mainDarkColor,
        foregroundColor: AppColors.mainAppColor,
        centerTitle: true,
        title: const Text('Pick Avatar', style: AppStyles.regular16MainColor),
      ),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverFillRemaining(
              hasScrollBody: false,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: height * 0.018,
                  children: [
                    Center(
                      child: GestureDetector(
                        onTap: _pickAvatar,
                        child: Image.asset(
                          selectedAvatar,
                          width: context.width * 0.35,
                        ),
                      ),
                    ),
                    CustomTextField(
                      controller: nameController,
                      filled: true,
                      fillColor: AppColors.blackColor,
                      borderColor: AppColors.transparentColor,
                      style: AppStyles.regular16White,
                      prefixIcon: const Icon(
                        Icons.person,
                        color: AppColors.whiteColor,
                      ),
                    ),
                    CustomTextField(
                      controller: phoneController,
                      keyboardType: TextInputType.phone,
                      filled: true,
                      fillColor: AppColors.blackColor,
                      borderColor: AppColors.transparentColor,
                      style: AppStyles.regular16White,
                      prefixIcon: const Icon(
                        Icons.phone,
                        color: AppColors.whiteColor,
                      ),
                    ),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: TextButton(
                        onPressed: () {
                          /// going to reset password screen
                        },
                        child: const Text(
                          'Reset Password',
                          style: AppStyles.regular16White,
                        ),
                      ),
                    ),
                    const Spacer(),
                    CustomElevatedButton(
                      onPressed: () {},
                      backgroundColor: AppColors.redColor,
                      verticalPadding: height * 0.018,
                      child: const Text(
                        'Delete Account',
                        style: AppStyles.regular20White,
                      ),
                    ),
                    CustomElevatedButton(
                      onPressed: () {},
                      verticalPadding: height * 0.018,
                      child: const Text(
                        'Update Data',
                        style: AppStyles.regular20MainBlack,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}