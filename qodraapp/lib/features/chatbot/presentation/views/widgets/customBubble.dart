import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qodraapp/core/utlis/app_colors.dart';
import 'package:qodraapp/core/utlis/app_text_styles.dart';
import 'package:qodraapp/core/utlis/constants.dart';

class CustomBubble extends StatefulWidget {
  const CustomBubble({
    super.key,
    required this.isArabic,
    required this.message,
    required this.isUser,
  });

  final bool isArabic;
  final String message;
  final bool isUser;

  @override
  State<CustomBubble> createState() => _CustomBubbleState();
}

class _CustomBubbleState extends State<CustomBubble> {
  //late BorderRadius borderRadius;
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: EdgeInsets.symmetric(horizontal: 8.w),
        child: Container(
          padding: EdgeInsets.all(8.r),
          decoration: boxDecoration.copyWith(
            color: widget.isUser ? AppColors.yellow : AppColors.mainLighter,
            boxShadow: [
              BoxShadow(
                // ignore: deprecated_member_use
                color: AppColors.black.withOpacity(0.2),
                offset: const Offset(0, 5), // نزول لتحت
                blurRadius: 2,
                spreadRadius: 0,
              ),
            ],
            borderRadius: _getBorderRadius(),
          ),
          child: Text(
            widget.message,
            style: AppTextStyles.text14Regular.copyWith(height: 1.5.h),
          ),
        ));
  }

  //-------------------------------------------------------------
  BorderRadius _getBorderRadius() {
    final normal = Radius.circular(10.r);
    final small = Radius.circular(0.r);
    if (widget.isUser) {
      if (widget.isArabic) {
        return BorderRadius.only(
          topLeft: small,
          topRight: normal,
          bottomLeft: normal,
          bottomRight: normal,
        );
      } else {
        return BorderRadius.only(
          topLeft: normal,
          topRight: small,
          bottomLeft: normal,
          bottomRight: normal,
        );
      }
    } else {
      if (widget.isArabic) {
        return BorderRadius.only(
          topLeft: normal,
          topRight: small,
          bottomLeft: normal,
          bottomRight: normal,
        );
      } else {
        return BorderRadius.only(
          topLeft: small,
          topRight: normal,
          bottomLeft: normal,
          bottomRight: normal,
        );
      }
    }
  }
}
