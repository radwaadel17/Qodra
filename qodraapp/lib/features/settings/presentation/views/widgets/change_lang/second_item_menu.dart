import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qodraapp/core/utlis/app_colors.dart';
import 'package:qodraapp/core/utlis/app_text_styles.dart';

class SecondItemMenu extends StatelessWidget {
  const SecondItemMenu({
    super.key,
    required this.onTap,
    required this.lang,
  });
  final void Function() onTap;
  final String lang;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        SizedBox(
          height: 5.h,
        ),
        Divider(
          color: AppColors.lightGray,
          thickness: 1.w,
          endIndent: 10.w,
          indent: 10.w,
        ),
        GestureDetector(
            onTap: onTap,
            child: Padding(
              padding:  EdgeInsets.symmetric(horizontal: 8.w),
              child: Text(
                lang,
                style: AppTextStyles.text14Medium,
              ),
            )),
         SizedBox(
          height: 5.h,
        ),
      ],
    );
  }
}
