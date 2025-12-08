import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:qodraapp/core/utlis/appImages.dart';
import 'package:qodraapp/core/utlis/app_colors.dart';
import 'package:qodraapp/core/utlis/app_text_styles.dart';
import 'package:qodraapp/generated/l10n.dart';

class NameAndOpeningRow extends StatelessWidget {
  const NameAndOpeningRow({
    super.key,
    required this.workshopName,
    required this.isOpenNow,
  });
  final String workshopName;
  final bool isOpenNow;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      child: Row(
        children: [
          SizedBox(
              height: 40.h,
              width: 40.w,
              child: Image.asset(Assets.imagesWorkshop)),
          SizedBox(
            width: 5.w,
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  workshopName,
                  style: AppTextStyles.text16Medium,
                ),
                SizedBox(
                  height: 16.h,
                ),
                Row(
                  children: [
                    SvgPicture.asset(
                      isOpenNow ? Assets.imagesOnline : Assets.imagesClosed,
                      fit: BoxFit.contain,
                    ),
                    SizedBox(
                      width: 5.w,
                    ),
                    Text(
                      isOpenNow
                          ? S.of(context).openNow
                          : S.of(context).closedNow,
                      style: AppTextStyles.text12Regular
                          .copyWith(color: AppColors.darkGray),
                    )
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
