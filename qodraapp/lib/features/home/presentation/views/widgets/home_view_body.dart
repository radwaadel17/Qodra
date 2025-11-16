import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qodraapp/core/widgets/custom_dots_indicator.dart';
import 'package:qodraapp/features/home/presentation/views/widgets/custom_home_bar.dart';
import 'package:qodraapp/features/home/presentation/views/widgets/latest%20services%20container%20widgets/latest_service_container.dart';
import 'package:qodraapp/features/home/presentation/views/widgets/oil_change_reminder.dart';
import 'package:qodraapp/features/home/presentation/views/widgets/car%20details%20container%20widgets/page_view_car_container.dart';
import 'package:qodraapp/features/home/presentation/views/widgets/rank%20container%20widgets/rank_container.dart';
import 'package:qodraapp/features/home/presentation/views/widgets/workshop%20container%20widgets/workshop_container.dart';
import 'package:qodraapp/generated/l10n.dart';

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
 }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverToBoxAdapter(
            child: CustomHomebar(
              txt: S.of(context).welcomeHomeAppBar('ايمان'),
            ),
          ),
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
              onPageChanged: (pageNum){
                currentPage = pageNum ; 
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
            child:  OilChangeReminderContainer(txt : 'يومين'),
          ) , 
           SliverToBoxAdapter(
            child: SizedBox(
              height: 16.h,
            ),
          ),
          const SliverToBoxAdapter(
            child: LatestServices(),
          ) , 
          SliverToBoxAdapter(
            child: SizedBox(
              height: 16.h,
            ),
          ),
          const SliverToBoxAdapter(
            child:  RankContainer(noOfVisits: '5',),
          ) ,
           SliverToBoxAdapter(
            child: SizedBox(
              height: 16.h,
            ),
          ),
        ],
      ),
    );
  }
}


