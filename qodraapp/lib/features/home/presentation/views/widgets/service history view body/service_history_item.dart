import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qodraapp/core/utlis/app_colors.dart';
import 'package:qodraapp/core/utlis/app_text_styles.dart';
import 'package:qodraapp/features/home/domain/entities/lastest_services_entity.dart';
import 'package:qodraapp/features/home/presentation/views/widgets/car_name.dart';
import 'package:qodraapp/features/home/presentation/views/widgets/service%20history%20view%20body/oil_type_and_km.dart';
import 'package:qodraapp/features/home/presentation/views/widgets/service%20history%20view%20body/price_container.dart';
import 'package:qodraapp/features/home/presentation/views/widgets/service%20history%20view%20body/service_date_and_num.dart';

class ServiceHistoryItem extends StatelessWidget {
  const ServiceHistoryItem(
      {super.key, required this.serviceEntity, required this.serviceNum});
  final ServiceEntity serviceEntity;
  final int serviceNum;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      child: Container(
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(10.r),
            border: Border.all(width: 1, color: AppColors.main),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  CarName(txt: serviceEntity.carModel!),
                  SizedBox(
                    height: 24.h,
                  ),
                  Flexible(
                    child: Text(
                     serviceEntity.description!,
                      style: AppTextStyles.text16Medium,
                    ),
                  ),
                  SizedBox(
                    height: 16.h,
                  ),
                  serviceEntity.filterChanged!
                      ? OilTypeAndKMColumn(
                          serviceNum: serviceNum,
                          serviceEntity: serviceEntity,
                        )
                      : ServiceDateAndNum(
                          serviceNum: serviceNum,
                          serviceEntity: serviceEntity,
                        ),
                  PriceContainer(serviceEntity: serviceEntity),
                  SizedBox(
                    height: 16.h,
                  ),
                ]),
          )),
    );
  }
}
