// ignore: file_names
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qodraapp/core/utlis/screen_size.dart';
import 'package:qodraapp/core/widgets/custom_text_button.dart';
import 'package:qodraapp/features/onboarding/presentation/views/widgets/custom_page_view.dart';

class OnBoardingViewBody extends StatelessWidget {
  const OnBoardingViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Expanded(child: CustomPageView()),
        SizedBox(
          height: 46.h,
          width: context.screenWidth * 0.9,
          child: CustomTextButton(
            text: 'التالي',
            onPressed: () {},
          ),
        ),
        SizedBox(
          height: context.screenHeight * 0.1,
        )
        //buttom
      ],
    );
  }
}
