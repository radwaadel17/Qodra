import 'dart:math';

import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qodraapp/core/utlis/appImages.dart';

class ShapeArabicAi extends StatelessWidget {
  const ShapeArabicAi({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
        top: 15.h,
        right: -20.w,
        child: SizedBox(
            height: 52.23.h,
            width: 37.42.w,
            child: Image.asset(Assets.imagesChatShape)));
  }
}

class ShapeEnglishAi extends StatelessWidget {
  const ShapeEnglishAi({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
        top: 15.h,
        left: 20.w,
        child: SizedBox(
            height: 52.23.h,
            width: 37.42.w,
            child: Transform(
                transform: Matrix4.rotationY(pi),
                child: Image.asset(Assets.imagesChatShape))));
  }
}
