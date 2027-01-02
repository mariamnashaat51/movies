import 'package:flutter/material.dart';
import 'package:movies/core/app_routes.dart';
import 'package:movies/ui/screens/onBoarding/on_boarding_screen.dart';
import 'package:movies/ui/screens/update_profile/update_profile_screen.dart';
import 'package:movies/l10n/app_localizations.dart';
import 'ui/screens/splash/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.updateProfileRoutName,
      routes: {
        AppRoutes.splashRoutName: (context) => SplashScreen(),
        AppRoutes.onBoardingRoutName: (context) => OnBoardingScreen(),
        AppRoutes.updateProfileRoutName: (context) =>  UpdateProfileScreen(),
      },
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
    );
  }
}
