import 'package:flutter/material.dart';
import 'package:qodraapp/core/utlis/app_routes_name.dart';
import 'package:qodraapp/features/Auth/presentation/views/widgets/login_screen.dart';
import 'package:qodraapp/features/onboarding/presentation/views/onboarding_view.dart';
import 'package:qodraapp/features/onboarding/presentation/views/welcome_screen.dart';
import 'package:qodraapp/features/splash_screen/presentation/views/splash_view.dart';
/// Centralized route names

Route<dynamic> onGenerateRoute(RouteSettings settings) {
  switch (settings.name) {
    case RoutesName.splashScreen:
      return MaterialPageRoute(
        builder: (_) => const SplashView(),
        settings: settings,
      );
      case RoutesName.onboardingScreen:
      return MaterialPageRoute(
        builder: (_) => const OnboardingView(),
        settings: settings,
      );
      case RoutesName.welcomeScreen:
      return MaterialPageRoute(
        builder: (_) => const WelcomeView(),
        settings: settings,
      );
      case RoutesName.signInScreen:
      return MaterialPageRoute(
        builder: (_) => const LoginView(),
        settings: settings,
      );
    
    default:
      return MaterialPageRoute(
        builder: (_) => const Scaffold(
          body: Center(child: Text('Page not found')),
        ),
        settings: settings,
      );
  }
}




