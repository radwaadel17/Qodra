import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qodraapp/core/cubits/localization_cubit/localization_cubit.dart';
import 'package:qodraapp/core/functions/error_bar_function.dart';
import 'package:qodraapp/core/services/shared_perefrences.dart';
import 'package:qodraapp/core/utlis/appImages.dart';
import 'package:qodraapp/core/utlis/app_routes_name.dart';
import 'package:qodraapp/core/utlis/app_text_styles.dart';
import 'package:qodraapp/core/utlis/constants.dart';
import 'package:qodraapp/core/utlis/screen_size.dart';
import 'package:qodraapp/core/widgets/custom_text_button.dart';

class WelcomeViewBody extends StatefulWidget {
  const WelcomeViewBody({super.key});

  @override
  State<WelcomeViewBody> createState() => _WelcomeViewBodyState();
}

class _WelcomeViewBodyState extends State<WelcomeViewBody> {
  bool? isArabic;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: Column(
          children: [
            SizedBox(
              height: 16.h,
            ),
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
                width: context.screenWidth * 0.9,
                child: CustomTextButton(
                  text: 'العربية',
                  onPressed: () {
                    setState(() {
                      isArabic = true;
                      SharedPrefs.setBool(arabicPrefsKey, true);
                    });
                  },
                  isOutlined: true,
                  width: isArabic != null && isArabic == true ? 3 : 1,
                )),
            SizedBox(
              height: 16.h,
            ),
            SizedBox(
                width: context.screenWidth * 0.9,
                child: CustomTextButton(
                  text: 'English',
                  onPressed: () {
                    isArabic = false;
                    SharedPrefs.setBool(arabicPrefsKey, false);
                    setState(() {});
                  },
                  isOutlined: true,
                  width: isArabic != null && isArabic == false ? 3 : 1,
                )),
            SizedBox(
              height: 32.h,
            ),
            CustomTextButton(
                text: 'استمرار',
                onPressed: () {
                  if (isArabic == null) {
                    buildErrorBar(context,
                        'يرجى اختيار اللغة أولاً — Please select a language first');
                    return;
                  }
                  String langType = isArabic == true ? 'ar' : 'en';
                  BlocProvider.of<LocalizationCubit>(context)
                      .changeLan(Locale(langType));
                  SharedPrefs.setBool(viewOnboarding, true);
                  Navigator.pushReplacementNamed(
                      context, RoutesName.signInScreen);
                })
          ],
        ),
      ),
    );
  }
}
