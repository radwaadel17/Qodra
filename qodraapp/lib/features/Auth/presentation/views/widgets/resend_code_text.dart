import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qodraapp/core/utlis/app_text_styles.dart';
import 'package:qodraapp/generated/l10n.dart';

class ResendCodeText extends StatelessWidget {
  const ResendCodeText({
    super.key,
    required this.seconds,
  });

  final int seconds;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Align(
          alignment: AlignmentDirectional.topEnd,
          child: Text(
            S.of(context).resendCodeAfter40Seconds(seconds),
            style: AppTextStyles.text12Regular,
          )),
    );
  }
}