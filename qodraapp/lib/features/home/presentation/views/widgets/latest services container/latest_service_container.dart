import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qodraapp/core/utlis/app_colors.dart';
import 'package:qodraapp/core/utlis/app_routes_name.dart';
import 'package:qodraapp/core/utlis/app_shadow.dart';
import 'package:qodraapp/core/utlis/app_text_styles.dart';
import 'package:qodraapp/core/utlis/constants.dart';
import 'package:qodraapp/features/home/domain/entities/lastest_services_entity.dart';
import 'package:qodraapp/features/home/presentation/views/widgets/latest%20services%20container/last_visits_summary_container.dart';
import 'package:qodraapp/generated/l10n.dart';
import 'package:skeletonizer/skeletonizer.dart';

class LatestServices extends StatelessWidget {
  const LatestServices({
    super.key, required this.isLoading, required this.sessionsList,
  });
  final bool isLoading ; 
  final List<LastServisesEntity> sessionsList ; 
  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: isLoading,
      child: Padding(
        padding: edgeInsets,
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.white,
            boxShadow: const [AppShadows.dropShadow],
            borderRadius: BorderRadius.circular(10.r),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding:
                    EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                child: Row(
                  children: [
                    Text(
                      S.of(context).LatestServices,
                      style: AppTextStyles.text16Medium,
                    ),
                    const Spacer(),
                    GestureDetector(
                        onTap: () => Navigator.pushNamed(
                            context, RoutesName.servicesHistoryScreen),
                        child: Text(
                          S.of(context).ViewAll,
                          style: AppTextStyles.text14Medium
                              .copyWith(color: AppColors.main),
                        )),
                  ],
                ),
              ),
              SizedBox(
                height: 16.h,
              ),
              const LastVisitSummaryContainer(
                  serviceInfo: 'تغيير زيت كامل + فلتر',
                  price: '150 ر.س',
                  dateOfService: '10/10/2022'),
              SizedBox(
                height: 16.h,
              ),
              const Visibility(
                visible: true,
                child: LastVisitSummaryContainer(
                    serviceInfo: 'تغيير زيت كامل + فلتر',
                    price: '150 ر.س',
                    dateOfService: '10/10/2022'),
              ),
              SizedBox(
                height: 16.h,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
