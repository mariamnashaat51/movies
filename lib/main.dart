import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:movies/core/app_routes.dart';
import 'package:movies/firebase_options.dart';
import 'package:movies/ui/screens/auth/forgetPassword/forget_password_screen.dart';
import 'package:movies/ui/screens/onBoarding/on_boarding_screen.dart';

import 'ui/screens/splash/splash_screen.dart';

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
      initialRoute: AppRoutes.splashRoutName,
      routes: {
        AppRoutes.splashRoutName: (context) => SplashScreen(),
        AppRoutes.onBoardingRoutName: (context) => OnBoardingScreen(),
        AppRoutes.forgetPasswordRoutName: (context) =>
        const ForgetPasswordScreen(),
      },
    );
  }
}