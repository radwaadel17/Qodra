import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:qodraapp/core/utlis/appImages.dart';
import 'package:qodraapp/core/utlis/app_text_styles.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 8.w),
        child: Row(
          children: [
            SvgPicture.asset(
              Assets.imagesArrowIcon,
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                'تسجيل الدخول',
                style: AppTextStyles.text18Medium,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
