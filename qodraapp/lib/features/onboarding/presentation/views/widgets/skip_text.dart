import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qodraapp/core/utlis/app_text_styles.dart';

class SkipText extends StatelessWidget {
  const SkipText({
    super.key,
    this.onTap,
  });
  final void Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return Positioned(
        top: 16.h,
        left: 16.w,
        child: GestureDetector(
          onTap: onTap,
          child: Text(
            'تخطي',
            style: AppTextStyles.text16Medium,
          ),
        ));
  }
}
