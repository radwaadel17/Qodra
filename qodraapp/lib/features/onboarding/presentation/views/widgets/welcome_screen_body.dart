import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qodraapp/core/utlis/appImages.dart';
import 'package:qodraapp/core/utlis/app_routes_name.dart';
import 'package:qodraapp/core/utlis/app_text_styles.dart';
import 'package:qodraapp/core/utlis/screen_size.dart';
import 'package:qodraapp/core/widgets/custom_text_button.dart';

class WelcomeViewBody extends StatelessWidget {
  const WelcomeViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: Column(
          children: [
            SizedBox(
                height: 100.h,
                width: 100.w,
                child: Image.asset(Assets.imagesLogoImage)),
            SizedBox(
              height: 24.h,
            ),
            Text(
              'مرحبًا بك',
              style: AppTextStyles.text22Medium,
            ),
            SizedBox(
              height: 16.h,
            ),
            SizedBox(
              width: context.screenWidth * 0.9,
              child: Text(
                '” جاهز تبدأ رحلتك مع قدرة؟ خليك على علم بكل تفاصيل سيارتك.”',
                style: AppTextStyles.text18Regular.copyWith(height: 1.3.h),
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(
              height: 64.h,
            ),
            Text(
              'اختر اللغة للأستمرار',
              style: AppTextStyles.text16Medium,
            ),
            SizedBox(
              height: 16.h,
            ),
            SizedBox(
                width: context.screenWidth,
                child: CustomTextButton(
                  text: 'العربية',
                  onPressed: () {},
                  isOutlined: true,
                )),
            SizedBox(
              height: 16.h,
            ),
            SizedBox(
                width: context.screenWidth,
                child: CustomTextButton(
                  text: 'English',
                  onPressed: () {},
                  isOutlined: true,
                )),
            SizedBox(
              height: 64.h,
            ),
            SizedBox(
              width: context.screenWidth * 0.9,
              child: CustomTextButton(text: 'استمرار', onPressed: () {
                Navigator.pushReplacementNamed(context, RoutesName.signInScreen);
              }),
            )
          ],
        ),
      ),
    );
  }
}
