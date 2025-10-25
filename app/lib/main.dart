import 'package:app/core/services/on_generate_routes.dart';
import 'package:app/core/services/service_locator.dart';
import 'package:app/features/splash_screen/presentation/views/splash_view.dart';
import 'package:app/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

void main() {
  runApp(const QodraApp());
  setup();
}

class QodraApp extends StatelessWidget {
  const QodraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      localizationsDelegates: const [
        S.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      locale: const Locale('ar'),
      debugShowCheckedModeBanner: false,
      onGenerateRoute: onGenerateRoute,
      initialRoute: SplashView.routeName,
      supportedLocales: S.delegate.supportedLocales,
      title: 'Flutter Demo',
    );
  }
}
