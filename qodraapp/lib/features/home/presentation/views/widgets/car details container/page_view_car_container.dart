import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qodraapp/features/home/presentation/views/widgets/car%20details%20container/car_container.dart';

class PageViewOfCarDetails extends StatelessWidget {
  const PageViewOfCarDetails(
      {super.key, required this.pageController, this.onPageChanged});
  final PageController pageController;
  final Function(int)? onPageChanged;
  @override
  Widget build(BuildContext context) {
    // ignore: deprecated_member_use
    final textScale = MediaQuery.of(context).textScaleFactor;
    return SizedBox(
      height: (textScale > 1.2 ? 230.h : 180.h),
      child: PageView.builder(
          reverse: true,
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
