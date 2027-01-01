import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movies/core/app_assets.dart';
import 'package:movies/core/app_colors.dart';
import 'package:movies/core/app_styles.dart';
import 'package:movies/core/app_utils.dart';
import 'package:movies/ui/common/widget/custom_elevated_button.dart';
import 'package:movies/ui/common/widget/custom_textField.dart';
import 'forget_password_cubit.dart';
import 'forget_password_state.dart';

class ForgetPasswordScreen extends StatelessWidget {
  const ForgetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ForgetPasswordCubit(),
      child: Scaffold(
        backgroundColor: AppColors.mainDarkColor,
        appBar: AppBar(
          backgroundColor: AppColors.transparentColor,
          elevation: 0,
          centerTitle: true,
          leading: IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(
              Icons.arrow_back,
              color: AppColors.mainAppColor,
            ),
          ),
          title: Text(
            'Forget Password',
            style: AppStyles.regular16MainColor,
          ),
        ),
        body: BlocConsumer<ForgetPasswordCubit, ForgetPasswordState>(
          listener: (context, state) {
            if (state is ForgetPasswordSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: Colors.green,
                ),
              );
              Navigator.pop(context);
            } else if (state is ForgetPasswordError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.error),
                  backgroundColor: AppColors.redColor,
                ),
              );
            }
          },
          builder: (context, state) {
            final cubit = context.read<ForgetPasswordCubit>();
            final isLoading = state is ForgetPasswordLoading;

            return SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: context.width * 0.045,
                vertical: context.height * 0.02,
              ),
              child: Form(
                key: cubit.formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Image.asset(
                      AppAssets.forgetPasswordImage,
                      height: context.height * 0.42,
                      fit: BoxFit.contain,
                    ),
                    SizedBox(height: context.height * 0.03),
                    CustomTextField(
                      controller: cubit.emailController,
                      keyboardType: TextInputType.emailAddress,
                      filled: true,
                      fillColor: AppColors.blackColor,
                      borderColor: AppColors.transparentColor,
                      hintText: 'Email',
                      hintStyle: AppStyles.regular16White,
                      style: AppStyles.regular16White,
                      prefixIcon: const Icon(
                        Icons.email,
                        color: AppColors.whiteColor,
                      ),
                      onValidator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Please enter your email';
                        }
                        final emailRegex = RegExp(
                          r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                        );
                        if (!emailRegex.hasMatch(value.trim())) {
                          return 'Please enter a valid email address';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: context.height * 0.03),
                    CustomElevatedButton(
                      onPressed: isLoading ? () {} : cubit.resetPassword,
                      backgroundColor: isLoading
                          ? AppColors.mainLightColor
                          : AppColors.mainAppColor,
                      verticalPadding: context.height * 0.015,
                      child: isLoading
                          ? const SizedBox(
                        height: 24,
                        width: 24,
                        child: CircularProgressIndicator(
                          color: AppColors.mainDarkColor,
                          strokeWidth: 2.5,
                        ),
                      )
                          : Text(
                        'Verify Email',
                        style: AppStyles.regular20MainBlack,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}