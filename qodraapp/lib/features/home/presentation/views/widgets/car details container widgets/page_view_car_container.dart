import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qodraapp/features/home/presentation/views/widgets/car%20details%20container%20widgets/car_container.dart';

class PageViewOfCarDetails extends StatelessWidget {
  const PageViewOfCarDetails({super.key, required this.pageController, this.onPageChanged});
  final PageController pageController;
  final Function(int)? onPageChanged ; 
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 180.h,
      child: PageView.builder(
        reverse:  true,
        onPageChanged: onPageChanged,
          controller: pageController,
          clipBehavior: Clip.none,
          scrollDirection: Axis.horizontal,
          itemCount: 3,
          itemBuilder: (context, index) {
            return const CarContainer(
                model: '', plateNumber: '', oilStatus: '');
          }),
    );
  }
}
