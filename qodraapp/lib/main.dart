import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:qodraapp/core/services/on_generate_routes.dart';
import 'package:qodraapp/core/services/service_locator.dart';
import 'package:qodraapp/core/services/shared_perefrences.dart';
import 'package:qodraapp/features/splash_screen/presentation/views/splash_view.dart';
import 'package:qodraapp/generated/l10n.dart';

void main() async {
  runApp(const QodraApp());
  setup();
  await SharedPrefs.init();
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
