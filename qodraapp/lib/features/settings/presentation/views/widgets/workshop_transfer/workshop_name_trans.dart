import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qodraapp/core/utlis/app_colors.dart';
import 'package:qodraapp/core/utlis/app_text_styles.dart';

class WorkShopNameTrans extends StatelessWidget {
  const WorkShopNameTrans({
    super.key,
    required this.name,
  });
  final String name;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Container(
          width: double.infinity.w,
          height: 46.h,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10.r),
              border: Border.all(
                color: AppColors.lightGray,
              )),
          child: Align(
            alignment: AlignmentDirectional.centerStart,
            child: Padding(
              padding: EdgeInsets.all(8.0.r),
              child: Text(
                name,
                style: AppTextStyles.text14Medium
                    .copyWith(color: AppColors.darkGray),
              ),
            ),
          )),
    );
  }
}
