import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qodraapp/core/utlis/app_colors.dart';
import 'package:qodraapp/core/utlis/app_text_styles.dart';

class CustomTextButton extends StatelessWidget {
  const CustomTextButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isOutlined, this.width,
  });
  final String text;
  final void Function()? onPressed;
  final bool? isOutlined;
  final double? width ;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: SizedBox(
        height: 46.h,
        child: TextButton(
            style: TextButton.styleFrom(
                backgroundColor:
                    isOutlined == true ? AppColors.white : AppColors.main,
                shape: isOutlined == true
                    ? RoundedRectangleBorder(
                        side: const BorderSide(color: AppColors.main, width: 1),
                        borderRadius: BorderRadius.circular(10.r),
                      )
                    : RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10.r))),
            onPressed: onPressed,
            child: Text(
              text,
              style: AppTextStyles.text20Medium.copyWith(
                  color: isOutlined == true ? AppColors.main : AppColors.white),
            )),
      ),
    );
  }
}
