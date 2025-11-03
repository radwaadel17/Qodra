import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qodraapp/core/functions/error_bar_function.dart';
import 'package:qodraapp/core/utlis/appImages.dart';
import 'package:qodraapp/core/utlis/app_routes_name.dart';
import 'package:qodraapp/core/utlis/screen_size.dart';
import 'package:qodraapp/core/widgets/custom_app_bar.dart';
import 'package:qodraapp/core/widgets/custom_text_button.dart';
import 'package:qodraapp/features/Auth/presentation/views/widgets/otp_row_codes.dart';
import 'package:qodraapp/features/Auth/presentation/views/widgets/resend_code_text.dart';
import 'package:qodraapp/features/Auth/presentation/views/widgets/sub_title_text.dart';
import 'package:qodraapp/generated/l10n.dart';

class OtpVerificationBody extends StatefulWidget {
  const OtpVerificationBody({super.key});

  @override
  State<OtpVerificationBody> createState() => _OtpVerificationBodyState();
}

class _OtpVerificationBodyState extends State<OtpVerificationBody> {
  late final List<TextEditingController> textEditingControllerList;
  int seconds = 40;
  Timer? timer;
  //----------------------------------------------------------------
  @override
  void initState() {
    super.initState();
    startTimer();
    textEditingControllerList =
        List.generate(5, (_) => TextEditingController());
  }
  //----------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
        child: Column(
      children: [
        CustomAppBar(txt: S.of(context).resetPassword),
        SizedBox(height: 32.h),
        Image.asset(Assets.imagesResetPassword, height: 100.h, width: 100.w),
        SizedBox(height: 32.h),
        SubTitleText(txt: S.of(context).enterVerificationCode),
        SizedBox(height: 16.h),
        OtpRowCodes(textEditingControllerList: textEditingControllerList),
        SizedBox(
          height: 16.h,
        ),
        ResendCodeText(seconds: seconds),
        SizedBox(height: 32.h),
        SizedBox(
            width: context.screenWidth * 0.9,
            child: CustomTextButton(
                text: S.of(context).sendCode,
                onPressed: () {
                  Navigator.pushNamed(context, RoutesName.resetPasswordScreen);
                })),
        SizedBox(
          height: 16.h,
        ),
        SizedBox(
            width: context.screenWidth * 0.9,
            child: CustomTextButton(
              text: S.of(context).reenterCode,
              onPressed: () {
                if (seconds > 0) {
                  buildErrorBar(context, S.of(context).waitUntilTimerEnds);
                } else {
                  clearData();
                  startTimer();
                  setState(() {});
                }
              },
              isOutlined: true,
            )),
      ],
    ));
  }

  //--------------------------------------------------------------
  startTimer() {
    timer?.cancel();
    setState(() {
      seconds = 40;
    });
    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (seconds > 0) {
        setState(() {
          seconds--;
        });
      } else {
        timer.cancel();
      }
    });
  }

  @override
  void dispose() {
    for (final controller in textEditingControllerList) {
      controller.dispose();
    }
    timer?.cancel();
    super.dispose();
  }

  void clearData() {
    for (final controller in textEditingControllerList) {
      controller.clear();
    }
  }
}
