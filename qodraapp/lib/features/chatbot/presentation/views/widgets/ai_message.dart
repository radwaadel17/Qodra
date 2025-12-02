import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qodraapp/core/utlis/app_colors.dart';
import 'package:qodraapp/core/utlis/app_text_styles.dart';
import 'package:qodraapp/core/utlis/constants.dart';
import 'package:qodraapp/features/chatbot/presentation/views/widgets/shapes.dart';

class AiMessage extends StatelessWidget {
  const AiMessage({
    super.key,
    required this.isArabic, required this.message,
  });

  final bool isArabic;
  final String message ; 
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            isArabic ? const ShapeArabicAi() : const ShapeEnglishAi(),
            Container(
              padding: EdgeInsets.all(8.r),
              decoration: boxDecoration
                  .copyWith(color: AppColors.mainLighter, boxShadow: [
                BoxShadow(
                  // ignore: deprecated_member_use
                  color: AppColors.black.withOpacity(0.2),
                  offset: const Offset(0, 5), // نزول لتحت
                  blurRadius: 2,
                  spreadRadius: 0,
                ),
              ]),
              child: Text(
               message,
                style:
                    AppTextStyles.text14Regular.copyWith(height: 1.5.h),
              ),
            ),
          ],
        ),
      ),
    );
  }
}