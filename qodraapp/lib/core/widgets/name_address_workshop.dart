import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:qodraapp/core/utlis/appImages.dart';
import 'package:qodraapp/core/utlis/app_colors.dart';
import 'package:qodraapp/core/utlis/app_text_styles.dart';

class NameAndAdressOfWorkShop extends StatelessWidget {
  const NameAndAdressOfWorkShop({
    super.key,
    required this.name,
    required this.address,
  });
  final String name;
  final String address;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
            name,
            style: AppTextStyles.text16Medium,
          ),
          SizedBox(
            height: 16.h,
          ),
          Row(
            children: [
              SvgPicture.asset(Assets.imagesLocationIcon),
              SizedBox(
                width: 5.w,
              ),
              Expanded(
                  child: Text(
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                address,
                style: AppTextStyles.text12Regular
                    .copyWith(color: AppColors.darkGray),
              )),
            ],
          ),
        ],
      ),
    );
  }
}
