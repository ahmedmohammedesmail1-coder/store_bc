import 'package:flutter/material.dart';
import 'package:store_bc/features/home/screens/home_screen.dart';
import 'package:store_bc/features/login/views/login_screen.dart';
import 'package:store_bc/features/onboarding_screen/widgets/onboarding_screen.dart';

class AppRouting{
  static const String homeScreen = '/homeScreen';
  static const String loginScreen = '/loginScreen';
  static const String onBoardingScreen = '/onboardingScreen';
  static Map<String, WidgetBuilder> routes = {
    homeScreen: (context) => HomeScreen(),
    loginScreen: (context) => LoginScreen(),
    onBoardingScreen: (context) => OnboardingScreen(),
  };
}