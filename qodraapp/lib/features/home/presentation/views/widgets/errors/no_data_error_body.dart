import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:qodraapp/core/utlis/appImages.dart';
import 'package:qodraapp/core/utlis/app_colors.dart';
import 'package:qodraapp/core/utlis/app_text_styles.dart';

class NoDataErrorBody extends StatelessWidget {
  const NoDataErrorBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
            height: 200.h,
            width: 200.w,
            child: SvgPicture.asset(Assets.imagesNoDataError)),
        SizedBox(
          height: 5.h,
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 30.w),
          child: Center(
            child: Row(
              children: [
                Expanded(
                  child: Text(
                      textAlign: TextAlign.center,
                      'لا توجد بيانات متاحة حالياً  يرجى المحاولة لاحقاً او التواصل مع',
                      style: AppTextStyles.text16Regular
                          .copyWith(color: AppColors.main)),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
