import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qodraapp/core/utlis/appImages.dart';
import 'package:qodraapp/core/utlis/app_text_styles.dart';
import 'package:qodraapp/core/utlis/screen_size.dart';
import 'package:qodraapp/core/widgets/custom_app_bar.dart';
import 'package:qodraapp/core/widgets/custom_text_button.dart';
import 'package:qodraapp/core/widgets/custom_text_field.dart';
import 'package:qodraapp/features/Auth/presentation/views/widgets/sub_title_text.dart';
import 'package:qodraapp/features/Auth/presentation/views/widgets/text_span_log_in.dart';

class LoginViewBody extends StatefulWidget {
  const LoginViewBody({super.key});

  @override
  State<LoginViewBody> createState() => _LoginViewBodyState();
}

class _LoginViewBodyState extends State<LoginViewBody> {
  GlobalKey<FormState> globalKey = GlobalKey();
  AutovalidateMode autovalidateMode = AutovalidateMode.disabled ;
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Center(
        child: Form(
          key: globalKey,
          autovalidateMode: autovalidateMode,
          child: Column(
            children: [
              const CustomAppBar(),
              SizedBox(
                height: 32.h,
              ),
              SizedBox(
                  height: 100.h,
                  width: 100.w,
                  child: Image.asset(Assets.imagesLogoImage)),
              SizedBox(
                height: 32.h,
              ),
              const SubTitleText(txt: 'رقم الهاتف '),
              SizedBox(
                height: 10.h,
              ),
              const CustomTextField(
                isPassword: false,
                txt: 'رقم الهاتف',
                prefixImage: Assets.imagesDeviceIcon,
                textInputType: TextInputType.phone,
              ),
              SizedBox(
                height: 16.h,
              ),
              const SubTitleText(txt: 'كلمة السر'),
              SizedBox(
                height: 10.h,
              ),
              const CustomTextField(
                isPassword: true,
                txt: 'كلمة السر',
                prefixImage: Assets.imagesLockIcon,
                textInputType: TextInputType.text,
              ),
              SizedBox(
                height: 5.h,
              ),
              Align(
                  alignment: Alignment.topLeft,
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: Text(
                      'هل نسيت كلمة السر؟',
                      style: AppTextStyles.text12Regular,
                    ),
                  )),
              SizedBox(
                height: 32.h,
              ),
              SizedBox(
                  width: context.screenWidth * 0.9,
                  child:
                      CustomTextButton(text: 'تسجيل الدخول', onPressed: () {
                     if(globalKey.currentState!.validate()){
                      globalKey.currentState!.save();
                     }
                     else{
                      
                      setState(() {
                      autovalidateMode = AutovalidateMode.always;
                      });
                     }
                      })),
              SizedBox(
                height: 10.h,
              ),
              const TextSpanLogIn()
            ],
          ),
        ),
      ),
    );
  }
}
