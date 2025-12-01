import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:qodraapp/core/utlis/appImages.dart';
import 'package:qodraapp/core/utlis/app_text_styles.dart';

class AdditonalSettingsRow extends StatelessWidget {
  const AdditonalSettingsRow(
      {super.key, required this.txt, required this.onTap});
  final String txt;
  final void Function() onTap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              txt,
              style: AppTextStyles.text16Medium,
            ),
            SvgPicture.asset(Assets.imagesSetttingsArrow),
          ],
        ),
      ),
    );
  }
}
