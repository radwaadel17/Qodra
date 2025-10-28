import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:qodraapp/core/utlis/appImages.dart';
import 'package:qodraapp/core/utlis/app_colors.dart';
import 'package:qodraapp/core/utlis/app_text_styles.dart';
import 'package:qodraapp/core/utlis/screen_size.dart';
import 'package:qodraapp/features/onboarding/domain/entities/on_boarding_entity.dart';

class PageViewItem extends StatefulWidget {
  const PageViewItem({super.key, required this.onBoardingEntity});
  final OnBoardingEntity onBoardingEntity;

  @override
  State<PageViewItem> createState() => _PageViewItemState();
}

class _PageViewItemState extends State<PageViewItem> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SizedBox(
        child: Stack(
          children: [
            Positioned(
                top: 16.h,
                right: 16.w,
                child: SvgPicture.asset(Assets.imagesArrowIcon)),
            Positioned(
                top: 16.h,
                left: 16.w,
                child: GestureDetector(
                  child: Text(
                    'تخطي',
                    style: AppTextStyles.text16Medium,
                  ),
                )),
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SvgPicture.asset(widget.onBoardingEntity.img),
                  SizedBox(
                    height: 56.h,
                  ),
                  SizedBox(
                      width: context.screenWidth * 0.8,
                      child: Text(
                        widget.onBoardingEntity.title,
                        style: AppTextStyles.text20Medium,
                        textAlign: TextAlign.center,
                      )),
                  SizedBox(
                    height: 16.h,
                  ),
                  SizedBox(
                      width: context.screenWidth * 0.8,
                      child: Text(
                        widget.onBoardingEntity.subtitle,
                        style: AppTextStyles.text16Regular
                            .copyWith(color: AppColors.darkGray, height: 1.3.h),
                        textAlign: TextAlign.center,
                      )),
                  SizedBox(
                    height: 16.h,
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

class CustomDotsIndicator extends StatelessWidget {
  const CustomDotsIndicator({
    super.key, required this.currentPage,
  });
 final int currentPage ;
  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: DotsIndicator(
        dotsCount: 3,
        position: currentPage.toDouble(),
        decorator: DotsDecorator(
          activeColor: AppColors.main,
          color: Colors.white,
          size: Size.square(12.r),
          activeSize: Size(12.r, 12.r),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(6.0.r),
            side: const BorderSide(
                color: Colors.red, width: 1), // ⚪ inactive بحدود حمراء
          ),
          activeShape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(6.0.r),
          ),
        ),
      ),
    );
  }
}
