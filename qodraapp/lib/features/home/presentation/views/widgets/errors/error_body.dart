import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:qodraapp/core/utlis/appImages.dart';
import 'package:qodraapp/core/utlis/app_text_styles.dart';

import '../../../../../../core/utlis/app_colors.dart';

class ErrorBody extends StatelessWidget {
  const ErrorBody({super.key, required this.msg});
  final String msg;
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
            height: 200.h,
            width: 200.w,
            child: SvgPicture.asset(Assets.imagesOccurError)),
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
                      msg,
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
