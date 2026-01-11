import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qodraapp/core/utlis/app_text_styles.dart';

class WisdomText extends StatelessWidget {
  const WisdomText({super.key, required this.txt, required this.colorRank});
  final String txt;
  final Color colorRank ; 
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
          color: colorRank,
          borderRadius: BorderRadius.circular(10.r)),
      child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
          child: Center(
            child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Flexible(
                child: Text(
                textAlign: TextAlign.center,
                txt,
                style: AppTextStyles.text14Medium.copyWith(height: 1.3.h),
              )),
            ],
          ))),
    );
  }
}
