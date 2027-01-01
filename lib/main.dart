import 'package:flutter/material.dart';
import 'package:movies/core/app_routes.dart';
import 'package:movies/core/shared_prefs_utils.dart';
import 'package:movies/ui/screens/auth/login/login_screen.dart';
import 'package:movies/ui/screens/onBoarding/on_boarding_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final bool showOnBoarding = await getOnBoarding();

  runApp(MyApp(showOnBoarding: showOnBoarding));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.showOnBoarding});
  final bool showOnBoarding;
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: showOnBoarding
          ? AppRoutes.onBoardingRoutName
          : AppRoutes.loginRoutName,
      routes: {
        AppRoutes.onBoardingRoutName: (context) => OnBoardingScreen(),
        AppRoutes.loginRoutName: (context) => LoginScreen(),
      },
    );
  }
}
