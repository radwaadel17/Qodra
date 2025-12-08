import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qodraapp/core/widgets/custom_app_bar.dart';
import 'package:qodraapp/features/home/presentation/views/widgets/car%20details%20view%20body/all_cars_details.dart';
import 'package:qodraapp/features/home/presentation/views/widgets/oil_change_reminder.dart';
import 'package:qodraapp/generated/l10n.dart';

class CarDetailsViewBody extends StatelessWidget {
  const CarDetailsViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        children: [
          CustomAppBar(
            txt: S.of(context).CarDetailsScreenTitle,
            onTap: () {
              Navigator.pop(context);
            },
          ),
          ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: EdgeInsets.zero,
              itemCount: 2,
              itemBuilder: (context, index) {
                return const AllCarDetails();
              }),
          SizedBox(
            height: 10.h,
          ),
          const OilChangeReminderContainer(txt: 'يومين'),
          SizedBox(
            height: 20.h,
          ),
        ],
      ),
    );
  }
}
