import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qodraapp/core/utlis/app_colors.dart';
import 'package:qodraapp/core/utlis/app_shadow.dart';

final EdgeInsets edgeInsets = EdgeInsets.symmetric(horizontal: 16.w);
final BoxDecoration boxDecoration = BoxDecoration(
  borderRadius: BorderRadius.circular(10.r),
  color: AppColors.white,
  boxShadow: const [AppShadows.dropShadow],
);
const baseUrl = 'http://qudrasaas.runasp.net';
const String tokenSecureKey = 'userToken';
const String userIdSecureKey = 'UserId';
const String userIdToken =
    'http://schemas.xmlsoap.org/ws/2005/05/identity/claims/nameidentifier';

//---------------------------------------------------------
const String userInfoDataKeyBox = 'userInfoDataKey';
const String userInfoDataKey = 'userInfoDataKey';
const String carsInfoDataKeyBox = 'carsInfoDataBox';
const String servicesDataKeyBox = 'servicesDataKeyBox';
const String workShopsDataKeyBox = 'WorkShopDataKeyBox';

//---------------------------------------------------------

const String isLoggedInKey = 'isLoggedInKey';
const String viewOnboarding = 'viewOnboarding';
const String selectedLang = 'selectedLang';
const String selectedLanguageType = 'selectedLanguageType';
