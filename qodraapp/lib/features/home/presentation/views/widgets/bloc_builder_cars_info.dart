import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qodraapp/core/widgets/custom_dots_indicator.dart';
import 'package:qodraapp/features/home/domain/entities/cars_info_entity.dart';
import 'package:qodraapp/features/home/presentation/manager/car_info_cubit.dart/car_info_cubit.dart';
import 'package:qodraapp/features/home/presentation/manager/car_info_cubit.dart/car_info_states.dart';
import 'package:qodraapp/features/home/presentation/views/widgets/car%20details%20container/page_view_car_container.dart';
import 'package:skeletonizer/skeletonizer.dart';
class BlocBuilderCarsInfo extends StatefulWidget {
  const BlocBuilderCarsInfo({super.key});

  @override
  State<BlocBuilderCarsInfo> createState() => _BlocBuilderCarsInfoState();
}
class _BlocBuilderCarsInfoState extends State<BlocBuilderCarsInfo> {
  int currentPage = 0;
  late PageController pageController;
  @override
  void initState() {
    pageController = PageController(initialPage: 0);
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return   SliverToBoxAdapter(
            child: BlocBuilder<CarInfoCubit, CarInfoState>(
              builder: (context, state) {
                List<CarsInfoEntity> carsList = [];
                bool enabled = false;
                if (state is CarInfoSucsess) {
                  carsList = state.cars;
                } else if (state is CarInfoLoading) {
                  enabled = true;
                }
                return Skeletonizer(
                  enabled: enabled,
                  child: Column(
                    children: [
                      PageViewOfCarDetails(
                        pageController: pageController,
                        onPageChanged: (pageNum) {
                          currentPage = pageNum;
                          setState(() {});
                        },
                        cars: carsList,
                      ),
                      SizedBox(
                        height: 16.h,
                      ),
                      CustomDotsIndicator(
                        currentPage: currentPage >= carsList.length ? 0 : currentPage,
                        dotsCount: carsList.isEmpty ? 1 : carsList.length,
                      ),
                    ],
                  ),
                );
              },
            ),
          );
  }
}