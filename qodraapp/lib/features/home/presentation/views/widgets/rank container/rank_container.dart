import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qodraapp/core/utlis/appImages.dart';
import 'package:qodraapp/core/utlis/app_colors.dart';
import 'package:qodraapp/core/utlis/app_shadow.dart';
import 'package:qodraapp/core/utlis/app_text_styles.dart';
import 'package:qodraapp/features/home/presentation/views/widgets/wisdom_text.dart';
import 'package:qodraapp/generated/l10n.dart';

class RankContainer extends StatelessWidget {
  const RankContainer({super.key, required this.noOfVisits});
  final String noOfVisits;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Container(
        decoration: BoxDecoration(
          boxShadow: const [AppShadows.dropShadow],
          borderRadius: BorderRadius.circular(10.r),
          color: AppColors.white,
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
          child: Column(
            children: [
              Row(
                children: [
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        S.of(context).levelNormal,
                        style: AppTextStyles.text14Medium,
                      ),
                      SizedBox(
                        height: 10.h,
                      ),
                      Text(
                        S.of(context).visitCount(noOfVisits),
                        style: AppTextStyles.text12Regular
                            .copyWith(color: AppColors.darkGray),
                      ),
                    ],
                  ),
                  const Spacer(),
                  SizedBox(
                      height: 50.h,
                      width: 50.w,
                      child: Image.asset(Assets.imagesSilver)),
                ],
              ),
              SizedBox(
                height: 16.h,
              ),
              const WisdomText(
                txt: ' البداية القوية دائمًا هي أهم خطوة',
              ),
              SizedBox(
                height: 16.h,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
