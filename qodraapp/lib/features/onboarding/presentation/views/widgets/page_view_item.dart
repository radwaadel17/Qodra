import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:qodraapp/core/utlis/appImages.dart';
import 'package:qodraapp/core/utlis/app_colors.dart';
import 'package:qodraapp/core/utlis/app_text_styles.dart';
import 'package:qodraapp/core/utlis/screen_size.dart';
import 'package:qodraapp/features/onboarding/domain/entities/on_boarding_entity.dart';

class PageViewItem extends StatelessWidget {
  const PageViewItem({super.key, required this.onBoardingEntity});
  final OnBoardingEntity onBoardingEntity;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SizedBox(
        height: context.screenHeight * 0.5,
        child: Stack(
          children: [
            Positioned(
                top: 16.h,
                right: 16.w,
                child: SvgPicture.asset(Assets.imagesArrowIcon)),
            Positioned(
                top: 16.h,
                left: 16.w,
                child: Text(
                  'تخطي',
                  style: AppTextStyles.text16Medium,
                )),
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SvgPicture.asset(onBoardingEntity.img),
                  SizedBox(
                    height: 56.h,
                  ),
                  SizedBox(
                      width: context.screenWidth * 0.8,
                      child: Text(
                        onBoardingEntity.title,
                        style: AppTextStyles.text20Medium,
                        textAlign: TextAlign.center,
                      )),
                  SizedBox(
                    height: 16.h,
                  ),
                  SizedBox(
                      width: context.screenWidth * 0.8,
                      child: Text(
                        onBoardingEntity.subtitle,
                        style: AppTextStyles.text16Regular
                            .copyWith(color: AppColors.darkGray, height: 1.3.h),
                        textAlign: TextAlign.center,
                      ))
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
