import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:movies/core/app_assets.dart';
import 'package:movies/core/app_colors.dart';
import 'package:movies/core/app_routes.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.mainDarkColor,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: ZoomIn(
                duration: Duration(seconds: 2),
                child: Image.asset(AppAssets.logoImage),
              ),
            ),
            FadeInUp(
              onFinish: (direction) {
                Navigator.of(context)
                    .pushReplacementNamed(AppRoutes.onBoardingRoutName);
              },
              delay: Duration(seconds: 2),
              child: Image.asset(AppAssets.brandingImage),
            ),
          ],
        ),
      ),
    );
  }
}
