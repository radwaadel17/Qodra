import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qodraapp/core/utlis/app_colors.dart';
import 'package:qodraapp/core/utlis/app_text_styles.dart';
import 'package:qodraapp/core/utlis/constants.dart';

class Message extends StatelessWidget {
  const Message({
    super.key,
    required this.isArabic,
    required this.message,
  });

  final bool isArabic;
  final String message;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 8.w),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              padding: EdgeInsets.all(8.r),
              decoration: boxDecoration.copyWith(
                color: AppColors.mainLighter,
                boxShadow: [
                  BoxShadow(
                    // ignore: deprecated_member_use
                    color: AppColors.black.withOpacity(0.2),
                    offset: const Offset(0, 5), // نزول لتحت
                    blurRadius: 2,
                    spreadRadius: 0,
                  ),
                ],
                borderRadius: isArabic
                    ? BorderRadius.only(
                        bottomRight: Radius.circular(10.r),
                        bottomLeft: Radius.circular(10.r),
                        topLeft: Radius.circular(10.r))
                    : BorderRadius.only(
                        bottomRight: Radius.circular(10.r),
                        bottomLeft: Radius.circular(10.r),
                        topRight: Radius.circular(10.r)),
              ),
              child: Text(
                message,
                style: AppTextStyles.text14Regular.copyWith(height: 1.5.h),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
