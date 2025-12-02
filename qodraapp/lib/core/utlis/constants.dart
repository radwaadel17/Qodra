import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qodraapp/core/utlis/app_colors.dart';
import 'package:qodraapp/core/utlis/app_shadow.dart';

const String arabicPrefsKey = 'lang';
final EdgeInsets edgeInsets = EdgeInsets.symmetric(horizontal: 16.w);
final BoxDecoration boxDecoration = BoxDecoration(
  borderRadius: BorderRadius.circular(10.r),
  color: AppColors.white,
  boxShadow: const [AppShadows.dropShadow],
);
