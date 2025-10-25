import 'package:flutter/material.dart';
import 'package:qodraapp/features/splash_screen/presentation/views/splash_view.dart';
/// Centralized route names

Route<dynamic> onGenerateRoute(RouteSettings settings) {
  switch (settings.name) {
    case SplashView.routeName:
      return MaterialPageRoute(
        builder: (_) => const SplashView(),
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


/// Example pages included so this file is self-contained.
/// Replace these with your real pages or import them instead.



