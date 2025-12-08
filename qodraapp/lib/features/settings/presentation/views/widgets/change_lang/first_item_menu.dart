import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:qodraapp/core/utlis/appImages.dart';
import 'package:qodraapp/core/utlis/app_text_styles.dart';

class FirstItemMenu extends StatelessWidget {
  const FirstItemMenu({
    super.key,
    required this.lang,
    required this.visible,
  });

  final void Function() visible;

  final String lang;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        GestureDetector(
            onTap: visible,
            child: Padding(
              padding: EdgeInsets.all(8.0.r),
              child: SvgPicture.asset(Assets.imagesArrowMenu),
            )),
        SizedBox(
          width: 5.w,
        ),
        Text(
          lang,
          style: AppTextStyles.text14Medium,
        ),
        SizedBox(
          width: 5.w,
        ),
      ],
    );
  }
}
