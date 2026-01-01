import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qodraapp/core/services/service_locator.dart';
import 'package:qodraapp/core/widgets/custom_nav_bar.dart';
import 'package:qodraapp/features/chatbot/presentation/views/chatbot_view.dart';
import 'package:qodraapp/features/home/data/repos/HomeRepoImp.dart';
import 'package:qodraapp/features/home/presentation/manager/car_info_cubit.dart/car_info_cubit.dart';
import 'package:qodraapp/features/home/presentation/manager/latest_services_cubit.dart/latest_services_cubit.dart';
import 'package:qodraapp/features/home/presentation/manager/userInfoCubit/userInfoCubit.dart';
import 'package:qodraapp/features/home/presentation/manager/workshop_info_cubit/workshop_cubit.dart';
import 'package:qodraapp/features/home/presentation/views/widgets/home_view_body.dart';
import 'package:qodraapp/features/notifications/presentation/views/widgets/notification_view_body.dart';
import 'package:qodraapp/features/settings/presentation/views/widgets/settings_view_body.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final List<Widget> screenPage = const [
    HomeViewBody(),
    NotificationViewBody(),
    ChatBotView(),
    SettingsViewBody(),
  ]; // settings / notifications / chatbot
  int isSelected = 0;
  @override
  Widget build(BuildContext context) {
    // ignore: deprecated_member_use
    return MultiBlocProvider(
      providers: [
        BlocProvider<UserInfoCubit>(
          create: (context) => UserInfoCubit(getIt<HomeRepoImp>()),
        ),
        BlocProvider<CarInfoCubit>(
          create: (context) => CarInfoCubit(getIt<HomeRepoImp>()),
        ),
        BlocProvider(
            create: (context) => LatestServicesCubit(getIt<HomeRepoImp>())),

        BlocProvider(
            create: (context) => WorkShopCubit(getIt<HomeRepoImp>())),
      ],

      // ignore: deprecated_member_use
      child: WillPopScope(
        onWillPop: navLogic,
        child: Scaffold(
          body: AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            transitionBuilder: (child, animation) {
              return FadeTransition(
                opacity: animation,
                child: child,
              );
            },
            child: IndexedStack(
              key: ValueKey(isSelected),
              index: isSelected,
              children: screenPage,
            ),
          ),
          bottomNavigationBar: CustomNavBar(
            currentIndex: isSelected,
            changePage: (idx) {
              isSelected = idx;
              setState(() {});
            },
          ),
        ),
      ),
    );
  }

  // ---------------------------------------------
  Future<bool> navLogic() async {
    if (isSelected == 0) {
      SystemNavigator.pop();
    } else {
      isSelected = 0;
      setState(() {});
    }
    return false;
  }
}
