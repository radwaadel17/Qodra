import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:qodraapp/core/utlis/appImages.dart';

class ArrowIcon extends StatelessWidget {
  const ArrowIcon({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
        top: 16.h,
        right: 16.w,
        child: SvgPicture.asset(Assets.imagesArrowIcon));
  }
}
