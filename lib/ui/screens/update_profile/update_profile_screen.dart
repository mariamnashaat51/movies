import 'package:flutter/material.dart';
import 'package:movies/core/app_assets.dart';
import 'package:movies/core/app_colors.dart';
import 'package:movies/core/app_styles.dart';
import 'package:movies/core/app_utils.dart';
import 'package:movies/ui/screens/update_profile/widgets_update/profile_actions.dart';
import 'package:movies/ui/screens/update_profile/widgets_update/profile_text_field.dart';

import '../../../core/app_routes.dart';
import '../../../l10n/app_localizations.dart';
import 'app_text_validators.dart';
import 'avatar_picker_sheet.dart';

class UpdateProfileScreen extends StatefulWidget {
  const UpdateProfileScreen({super.key});

  @override
  State<UpdateProfileScreen> createState() => _UpdateProfileScreenState();
}

class _UpdateProfileScreenState extends State<UpdateProfileScreen> {
  final formKey = GlobalKey<FormState>();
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
  Future<void> _confirmDelete() async {
    final local = AppLocalizations.of(context)!;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppColors.blackColor,
        content: Text(local.deleteConfirm, style: AppStyles.regular16White),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(local.cancel, style: AppStyles.regular16MainColor),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(local.delete, style: AppStyles.regular16White),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;
    // TODO: delete account with Firebase
  }

  @override
  Widget build(BuildContext context) {
    final height = context.height;
    final local = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: AppColors.mainDarkColor,
      appBar: AppBar(
        backgroundColor: AppColors.mainDarkColor,
        foregroundColor: AppColors.mainAppColor,
        centerTitle: true,
        title: Text(local.pickAvatar, style: AppStyles.regular16MainColor),
      ),
      body: SafeArea(
        child: Form(
          key: formKey,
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
                      ProfileTextField(
                        controller: nameController,
                        icon: Icons.person,
                        onValidator: (value) => AppValidators.name(value, local),
                      ),
                      ProfileTextField(
                        controller: phoneController,
                        icon: Icons.phone,
                        keyboardType: TextInputType.phone,
                        onValidator: (value) => AppValidators.phone(value, local),
                      ),
                      Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: TextButton(
                          onPressed: () {
                            Navigator.pushNamed(context, AppRoutes.forgetPasswordRoutName);
                          },
                          child: Text(
                            local.resetPassword,
                            style: AppStyles.regular16White,
                          ),
                        ),
                      ),
                      const Spacer(),
                      ProfileActions(
                        onDelete: _confirmDelete,
                        onUpdate: () {
                          if (formKey.currentState!.validate()) {
                            // TODO: update user data
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}