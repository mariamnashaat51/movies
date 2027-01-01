import 'package:flutter/material.dart';
import 'package:movies/core/app_colors.dart';
import 'package:movies/core/app_routes.dart';
import 'package:movies/core/app_styles.dart';
import 'package:movies/core/app_utils.dart';
import 'package:movies/core/shared_prefs_utils.dart';
import 'package:movies/model/on_boarding_model.dart';
import 'package:movies/ui/common/widget/custom_elevated_button.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  final PageController pageController = PageController();

  int currentIndex = 0;

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double width = context.width;
    double height = context.height;
    final pages = OnBoardingModel.onBoardingPages;

    return Scaffold(
      backgroundColor: AppColors.transparentColor,
      body: PageView.builder(
        physics: NeverScrollableScrollPhysics(),
        controller: pageController,
        itemCount: pages.length,

        onPageChanged: (index) {
          setState(() {
            currentIndex = index;
          });
        },

        itemBuilder: (context, index) {
          final page = pages[index];

          return Stack(
            fit: StackFit.expand,
            children: [
              // Background Image
              Image.asset(page.imagePath, fit: BoxFit.cover),

              // Content
              Column(
                spacing: height * 0.02,
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (index > 0)
                    Container(
                      decoration: BoxDecoration(
                        color: AppColors.mainDarkColor,
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(40),
                        ),
                      ),
                      padding: EdgeInsets.symmetric(
                        horizontal: width * 0.022,
                        vertical: height * 0.022,
                      ),
                      child: Column(
                        spacing: height * 0.02,
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            page.title,
                            textAlign: TextAlign.center,
                            style: AppStyles.bold24White,
                          ),

                          if (page.description != null)
                            Text(
                              page.description!,
                              textAlign: TextAlign.center,
                              style: AppStyles.regular20White,
                            ),

                          // Next / Finish Button
                          CustomElevatedButton(
                            onPressed: () {
                              if (currentIndex < pages.length - 1) {
                                pageController.nextPage(
                                  duration: const Duration(milliseconds: 300),
                                  curve: Curves.easeInOut,
                                );
                              } else {
                                // TODO: save onBoarding state
                                saveOnBoardingState();
                                // TODO: Navigate to Login Screen
                                Navigator.of(
                                  context,
                                ).pushReplacementNamed(AppRoutes.loginRoutName);
                              }
                            },
                            radius: 15,
                            verticalPadding: height * 0.012,
                            child: Text(
                              currentIndex == 0
                                  ? 'Explore Now'
                                  : currentIndex == pages.length - 1
                                  ? 'Finish'
                                  : 'Next',
                              style: AppStyles.semiBold20MainDark,
                            ),
                          ),

                          // Back Button
                          if (currentIndex > 1)
                            CustomElevatedButton(
                              onPressed: () {
                                pageController.previousPage(
                                  duration: const Duration(milliseconds: 300),
                                  curve: Curves.easeInOut,
                                );
                              },
                              radius: 15,
                              verticalPadding: height * 0.012,
                              backgroundColor: AppColors.mainDarkColor,
                              borderSideColor: AppColors.mainAppColor,
                              child: Text(
                                'Back',
                                style: AppStyles.semiBold20MainColor,
                              ),
                            ),
                        ],
                      ),
                    ),

                  /// First Page
                  if (index == 0) ...[
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: width * 0.022),
                      child: Text(
                        page.title,
                        textAlign: TextAlign.center,
                        style: AppStyles.medium36White,
                      ),
                    ),

                    if (page.description != null)
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: width * 0.022,
                        ),
                        child: Text(
                          page.description!,
                          textAlign: TextAlign.center,
                          style: AppStyles.regular20WhiteLight,
                        ),
                      ),

                    Padding(
                      padding: EdgeInsets.only(
                        left: width * 0.022,
                        right: width * 0.022,
                        top: height * 0.022,
                        bottom: height * 0.06,
                        // horizontal: width * 0.022,
                        // vertical: height * 0.06,
                      ),
                      child: CustomElevatedButton(
                        onPressed: () {
                          if (currentIndex < pages.length - 1) {
                            pageController.nextPage(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeInOut,
                            );
                          } else {
                            // Navigate to Home Screen
                          }
                        },
                        radius: 15,
                        verticalPadding: height * 0.012,
                        child: Text(
                          currentIndex == 0
                              ? 'Explore Now'
                              : currentIndex == pages.length - 1
                              ? 'Finish'
                              : 'Next',
                          style: AppStyles.semiBold20MainDark,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}
