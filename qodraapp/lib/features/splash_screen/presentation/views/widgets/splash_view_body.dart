import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:qodraapp/core/utlis/appImages.dart';

class SplashViewBody extends StatefulWidget {
  const SplashViewBody({super.key});

  @override
  State<SplashViewBody> createState() => _SplashViewBodyState();
}

class _SplashViewBodyState extends State<SplashViewBody> {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: 100.h,
              width: 100.w,
              child: Center(
                  child: Image.asset(
                Assets.imagesLogoImage,
                fit: BoxFit.contain,
              )),
            ),
            const SizedBox(
              width: 16,
            ),
            SvgPicture.asset(
              Assets.imagesQodraLogoTxt,
              fit: BoxFit.contain,
            ),
          ],
        )
      ],
    );
  }
}
