import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qodraapp/core/utlis/app_colors.dart';
import 'package:qodraapp/core/utlis/app_shadow.dart';
import 'package:qodraapp/core/utlis/app_text_styles.dart';
import 'package:qodraapp/core/widgets/custom_app_bar.dart';
import 'package:qodraapp/features/home/presentation/views/widgets/car_name.dart';
import 'package:qodraapp/features/home/presentation/views/widgets/car_row_details.dart';
import 'package:qodraapp/generated/l10n.dart';

class CarDetailsViewBody extends StatelessWidget {
  const CarDetailsViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomAppBar(txt: S.of(context).CarDetailsScreenTitle),
        Expanded(
            child: ListView.builder(
                itemCount: 1,
                itemBuilder: (context, index) {
                  return AllCarDetails() ; 
                }))
      ],
    );
  }
}

class AllCarDetails extends StatelessWidget {
  const AllCarDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(10.r),
          boxShadow: const [AppShadows.dropShadow],
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            children: [
              const CarName(txt: ' تويوتا كورولا'),
              SizedBox(height:20.h,) , 
              CarRowDatails(txt1: S.of(context).model, txt2: '2020'   , textStyle: AppTextStyles.text16Medium,),
                          SizedBox(height: 20.h,) , 
          
              CarRowDatails(txt1: S.of(context).plateNumber, txt2: 'XYZ-123' , textStyle: AppTextStyles.text16Medium)  ,
                          SizedBox(height: 20.h,) , 
          
              CarRowDatails(txt1: S.of(context).oilStatus, txt2: 'جيدة' , textStyle: AppTextStyles.text16Medium),
                          SizedBox(height: 20.h,) , 
          
              CarRowDatails(txt1: S.of(context).currentKilometers, txt2: '65,000 كم' , textStyle: AppTextStyles.text16Medium),
                          SizedBox(height:20.h,) , 
          
              CarRowDatails(txt1: S.of(context).oilType, txt2: '5W-30 Synthetic' , textStyle: AppTextStyles.text16Medium),
                          SizedBox(height: 20.h,) , 
          
              CarRowDatails(txt1: S.of(context).lastOilChange, txt2: '65,000 كم' , textStyle: AppTextStyles.text16Medium),
                          SizedBox(height: 20.h,) , 
          
              CarRowDatails(txt1: S.of(context).nextChangeAfter, txt2: '15 سبتمبر 2025' , textStyle: AppTextStyles.text16Medium),
          
            ],
          ),
        ),
      ),
    );
  }
}
