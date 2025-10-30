import 'package:flutter/material.dart';
import 'package:qodraapp/core/utlis/app_colors.dart';
import 'package:qodraapp/core/utlis/app_text_styles.dart';

class TextSpanLogIn extends StatelessWidget {
  const TextSpanLogIn({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
          text: ' ليس لديك حساب؟',
          style: AppTextStyles.text12Regular
              .copyWith(color: AppColors.main),
          children: [
            TextSpan(
              text: ' تواصل مع الورشة لتسجيلك في النظام ',
              style: AppTextStyles.text12Regular
                  .copyWith(color: AppColors.black),
            )
          ]),
    );
  }
}
