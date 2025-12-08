import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qodraapp/core/utlis/app_colors.dart';
import 'package:qodraapp/core/utlis/app_routes_name.dart';
import 'package:qodraapp/core/utlis/app_shadow.dart';
import 'package:qodraapp/core/utlis/constants.dart';
import 'package:qodraapp/features/home/presentation/views/widgets/car_name.dart';
import 'package:qodraapp/features/home/presentation/views/widgets/car_row_details.dart';
import 'package:qodraapp/features/home/presentation/views/widgets/details_text.dart';
import 'package:qodraapp/generated/l10n.dart';

class CarContainer extends StatelessWidget {
  const CarContainer(
      {super.key,
      required this.model,
      required this.plateNumber,
      required this.oilStatus});
  final String model;
  final String plateNumber;
  final String oilStatus;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: edgeInsets,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(10.r),
          boxShadow: const [AppShadows.dropShadow],
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CarName(
                txt: ' تويوتا كورولا',
              ),
              SizedBox(
                height: 10.h,
              ),
              CarRowDatails(txt1: S.of(context).model, txt2: '2020'),
              SizedBox(
                height: 10.h,
              ),
              CarRowDatails(txt1: S.of(context).plateNumber, txt2: 'XYZ-456'),
              SizedBox(
                height: 10.h,
              ),
              CarRowDatails(txt1: S.of(context).oilStatus, txt2: 'جيدة'),
              const Spacer(),
              DetalisText(
                onTap: () {
                  Navigator.pushNamed(context, RoutesName.carDetailsScreen);
                },
                mainAxisAlignment: MainAxisAlignment.end,
              )
            ],
          ),
        ),
      ),
    );
  }
}
