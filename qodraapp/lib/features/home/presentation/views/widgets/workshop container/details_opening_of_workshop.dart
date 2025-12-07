import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:qodraapp/core/utlis/appImages.dart';
import 'package:qodraapp/core/utlis/app_text_styles.dart';
import 'package:qodraapp/features/home/presentation/views/widgets/details_text.dart';
import 'package:qodraapp/generated/l10n.dart';

class DetailsAndOpeninigOfWorkshop extends StatelessWidget {
  const DetailsAndOpeninigOfWorkshop({
    super.key,
    required this.isOpen,
    this.onTap,
  });
  final bool isOpen;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              SvgPicture.asset(
                  isOpen ? Assets.imagesOnline : Assets.imagesClosed),
              SizedBox(
                width: 5.w,
              ),
              Text(
                overflow: TextOverflow.ellipsis,
                maxLines: 1 ,
                isOpen ? S.of(context).openNow : S.of(context).closedNow,
                style: AppTextStyles.text12Regular,
              )
            ],
          ),
          SizedBox(
            height: 16.h,
          ),
          DetalisText(
            mainAxisAlignment: MainAxisAlignment.start,
            onTap: onTap,
          ),
        ],
      ),
    );
  }
}
