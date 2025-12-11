// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qodraapp/core/services/secure_prefs.dart';
import 'package:qodraapp/core/utlis/constants.dart';
import 'package:qodraapp/core/widgets/custom_dots_indicator.dart';
import 'package:qodraapp/features/home/domain/entities/user_entity.dart';
import 'package:qodraapp/features/home/presentation/manager/userInfoCubit/userInfoCubit.dart';
import 'package:qodraapp/features/home/presentation/manager/userInfoCubit/userInfoStates.dart';
import 'package:qodraapp/features/home/presentation/views/widgets/custom_home_bar.dart';
import 'package:qodraapp/features/home/presentation/views/widgets/latest%20services%20container/latest_service_container.dart';
import 'package:qodraapp/features/home/presentation/views/widgets/oil_change_reminder.dart';
import 'package:qodraapp/features/home/presentation/views/widgets/car%20details%20container/page_view_car_container.dart';
import 'package:qodraapp/features/home/presentation/views/widgets/rank%20container/rank_container.dart';
import 'package:qodraapp/features/home/presentation/views/widgets/workshop%20container/workshop_container.dart';
import 'package:qodraapp/generated/l10n.dart';
import 'package:skeletonizer/skeletonizer.dart';

class HomeViewBody extends StatefulWidget {
  const HomeViewBody({super.key});

  @override
  State<HomeViewBody> createState() => _HomeViewBodyState();
}

class _HomeViewBodyState extends State<HomeViewBody> {
  late PageController pageController;
  int currentPage = 0;
  @override
  void initState() {
    super.initState();
    pageController = PageController(initialPage: 0);
    fetchUserData();
  }
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverToBoxAdapter(child: BlocBuilder<UserInfoCubit, Userinfostates>(
            builder: (context, state) {
            UserInfoEntity userInfoEntity = UserInfoEntity(name: '');
            bool enabled = false;
            if (state is UserInfoSucsessState) {
              userInfoEntity = state.userInfoEntity;
            } else if (state is UserInfoLoadingState) {
              enabled = true;
            }
            return Skeletonizer(
              enabled: enabled,
              child: CustomHomebar(
                txt: S.of(context).welcomeHomeAppBar(userInfoEntity.name),
              ),
            );
          })),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 16.h,
            ),
          ),
          const SliverToBoxAdapter(
            child: WorkShopContainer(),
          ),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 16.h,
            ),
          ),
          SliverToBoxAdapter(
            child: PageViewOfCarDetails(
              pageController: pageController,
              onPageChanged: (pageNum) {
                currentPage = pageNum;
                setState(() {});
              },
            ),
          ),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 16.h,
            ),
          ),
          SliverToBoxAdapter(
            child: CustomDotsIndicator(
              currentPage: currentPage,
              dotsCount: 3,
            ),
          ),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 16.h,
            ),
          ),
          const SliverToBoxAdapter(
            child: OilChangeReminderContainer(txt: 'يومين'),
          ),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 16.h,
            ),
          ),
          const SliverToBoxAdapter(
            child: LatestServices(),
          ),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 16.h,
            ),
          ),
          const SliverToBoxAdapter(
            child: RankContainer(
              noOfVisits: '5',
            ),
          ),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 16.h,
            ),
          ),
        ],
      ),
    );
  }
   fetchUserData() async {
    String id = await SecurePrefs.getString(userIdSecureKey) ?? "";
    if (id.isNotEmpty) {
      BlocProvider.of<UserInfoCubit>(context).fetchUserInfo(id: id);
    }
  }
}
