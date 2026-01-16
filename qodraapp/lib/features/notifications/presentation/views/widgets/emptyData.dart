import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:qodraapp/core/utlis/appImages.dart';
import 'package:qodraapp/core/utlis/app_colors.dart';
import 'package:qodraapp/core/utlis/app_text_styles.dart';
import 'package:qodraapp/generated/l10n.dart';

class EmptyNotifications extends StatelessWidget {
  const EmptyNotifications({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
              height: 100.h,
              width: 100.w,
              child: SvgPicture.asset(Assets.imagesNoDataError)),
          SizedBox(
            height: 5.h,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 8.h),
            child: Center(
              child: Row(
                children: [
                  Expanded(
                    child: Text(S.of(context).technical_support,
                        textAlign: TextAlign.center,
                        style: AppTextStyles.text14Regular
                            .copyWith(height: 1.5.h)
                            .copyWith(color: AppColors.main)),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
