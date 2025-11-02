import 'package:flutter/material.dart';
import 'package:qodraapp/core/utlis/app_routes_name.dart';
import 'package:qodraapp/features/Auth/presentation/views/forget_password.dart';
import 'package:qodraapp/features/Auth/presentation/views/login_screen.dart';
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
      return PageRouteBuilder(
        settings: settings,
        transitionDuration: const Duration(milliseconds: 400),
        pageBuilder: (_, __, ___) => const OnboardingView(),
        transitionsBuilder: (_, animation, __, child) {
          return FadeTransition(
            opacity: animation,
            child: child,
          );
        },
      );
    case RoutesName.welcomeScreen:
      return PageRouteBuilder(
        settings: settings,
        transitionDuration: const Duration(milliseconds: 400),
        pageBuilder: (_, __, ___) => const WelcomeView(),
        transitionsBuilder: (_, animation, __, child) {
          return FadeTransition(
            opacity: animation,
            child: child,
          );
        },
      );
    case RoutesName.signInScreen:
      return PageRouteBuilder(
        settings: settings,
        transitionDuration: const Duration(milliseconds: 400),
        pageBuilder: (_, __, ___) => const LoginView(),
        transitionsBuilder: (_, animation, __, child) {
          return FadeTransition(
            opacity: animation,
            child: child,
          );
        },
      );
      case RoutesName.forgotPasswordScreen:
      return PageRouteBuilder(
        settings: settings,
        transitionDuration: const Duration(milliseconds: 400),
        pageBuilder: (_, __, ___) => const ForgetPasswordView(),
        transitionsBuilder: (_, animation, __, child) {
          return FadeTransition(
            opacity: animation,
            child: child,
          );
        },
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
