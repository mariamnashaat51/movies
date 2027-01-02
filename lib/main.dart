import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:movies/core/app_routes.dart';
import 'package:movies/firebase_options.dart';
import 'package:movies/l10n/app_localizations.dart';
import 'package:movies/ui/screens/auth/forgetPassword/forget_password_screen.dart';
import 'package:movies/ui/screens/onBoarding/on_boarding_screen.dart';
import 'package:movies/ui/screens/splash/splash_screen.dart';
import 'package:movies/ui/screens/update_profile/update_profile_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.onBoardingRoutName,
      routes: {
        AppRoutes.splashRoutName: (context) => const SplashScreen(),
        AppRoutes.onBoardingRoutName: (context) => const OnBoardingScreen(),
        AppRoutes.updateProfileRoutName: (context) =>
        const UpdateProfileScreen(),
        AppRoutes.forgetPasswordRoutName: (context) =>
        const ForgetPasswordScreen(),
      },
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
    );
  }
}