import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qodraapp/core/cubits/localization_cubit/localization_cubit.dart';
import 'package:qodraapp/core/cubits/localization_cubit/localization_cubit_states.dart';
import 'package:qodraapp/core/services/bloc_observer.dart';
import 'package:qodraapp/core/services/on_generate_routes.dart';
import 'package:qodraapp/core/services/secure_prefs.dart';
import 'package:qodraapp/core/services/service_locator.dart';
import 'package:qodraapp/core/services/shared_perefrences.dart';
import 'package:qodraapp/core/utlis/app_colors.dart';
import 'package:qodraapp/core/utlis/app_routes_name.dart';
import 'package:qodraapp/core/utlis/constants.dart';
import 'package:qodraapp/features/home/domain/entities/cars_info_entity.dart';
import 'package:qodraapp/features/home/domain/entities/service_entity.dart';
import 'package:qodraapp/features/home/domain/entities/user_info_entity.dart';
import 'package:qodraapp/features/home/domain/entities/work_shop_entity.dart';
import 'package:qodraapp/generated/l10n.dart';
import 'package:device_preview/device_preview.dart';
import 'package:hive_flutter/hive_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  setup();
  await SharedPrefs.init();
  await SecurePrefs.init();
  await Hive.initFlutter();
  Hive.registerAdapter(UserInfoEntityAdapter());
  Hive.registerAdapter(CarsInfoEntityAdapter());
  Hive.registerAdapter(ServiceEntityAdapter());
  Hive.registerAdapter(WorkShopEntityAdapter());
  await Hive.openBox<UserInfoEntity>(userInfoDataKeyBox);
  await Hive.openBox<CarsInfoEntity>(carsInfoDataBox);
  await Hive.openBox<ServiceEntity>(servicesDataBox);
  await Hive.openBox<WorkShopEntity>(workShopsDataBox);
  await Hive.openBox<ServiceEntity>(carServicesDataBox);
  Bloc.observer = MyBlocObserver();
  runApp(
    DevicePreview(
      enabled: !kReleaseMode,
      builder: (context) => BlocProvider(
        create: (context) => LocalizationCubit(),
        child: const Qodra(),
      ), // Wrap your app
    ),
  );
}

class Qodra extends StatelessWidget {
  const Qodra({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      child: BlocBuilder<LocalizationCubit, LocalizationType>(
        builder: (context, state) {
          Locale locale = const Locale('ar');
          if (state is LoadedLocalization) {
            locale = state.locale;
            SharedPrefs.setString(
                selectedLanguageType, state.locale.languageCode);
          }
          return MaterialApp(
            theme: ThemeData(
              scaffoldBackgroundColor: AppColors.white,
            ),
            localizationsDelegates: const [
              S.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: S.delegate.supportedLocales,
            locale: locale,
            builder: DevicePreview.appBuilder,
            debugShowCheckedModeBanner: false,
            onGenerateRoute: onGenerateRoute,
            initialRoute: RoutesName.splashScreen,
          );
        },
      ),
    );
  }
}
