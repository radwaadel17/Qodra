import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qodraapp/core/utlis/app_colors.dart';
import 'package:qodraapp/core/widgets/custom_app_bar.dart';
import 'package:qodraapp/features/home/presentation/views/widgets/car%20details%20view%20body/all_cars_details.dart';
import 'package:qodraapp/features/home/presentation/views/widgets/oil_change_reminder.dart';
import 'package:qodraapp/generated/l10n.dart';

class CarDetailsViewBody extends StatelessWidget {
  const CarDetailsViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      color: AppColors.main,
      backgroundColor: AppColors.white,
      onRefresh: () { 
        return Future.delayed(const Duration(seconds: 2));
       },
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: Column(
          children: [
            CustomAppBar(
              txt: S.of(context).CarDetailsScreenTitle,
              onTap: () {
                Navigator.pop(context);
              },
            ),
            const AllCarDetails(),
            SizedBox(
              height: 10.h,
            ),
            const OilChangeReminderContainer(txt: 'يومين'),
            SizedBox(
              height: 20.h,
            ),
          ],
        ),
      ),
    );
  }
}
