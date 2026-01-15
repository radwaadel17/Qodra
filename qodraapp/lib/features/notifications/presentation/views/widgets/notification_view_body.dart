import 'package:flutter/material.dart';
import 'package:qodraapp/core/utlis/app_colors.dart';
import 'package:qodraapp/features/notifications/presentation/views/widgets/notification_item.dart';
import 'package:qodraapp/features/notifications/presentation/views/widgets/types_notifaction_item.dart';
import 'package:skeletonizer/skeletonizer.dart';

class NotificationViewBody extends StatefulWidget {
  const NotificationViewBody({super.key});

  @override
  State<NotificationViewBody> createState() => _NotificationViewBodyState();
}

class _NotificationViewBodyState extends State<NotificationViewBody> {
  int isSelected = 0;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TypesNotificationRow(
            isSelected: isSelected,
            onTap: (idx) {
              isSelected = idx;
              setState(() {});
            }),
        Expanded(
          child: RefreshIndicator(
            color: AppColors.main,
            onRefresh: () async {},
            child: Skeletonizer(
              enabled: false,
              child: ListView.builder(
                  physics: const AlwaysScrollableScrollPhysics(),

                  padding: EdgeInsets.zero,
                  itemCount: 5,
                  itemBuilder: (context, index) {
                    return const NotificationItem(
                        txt: 'حان وقت تغيير الزيت! حافظ على أداء محركك المثالي.');
                  }),
            ),
          ),
        )
      ],
    );
  }
}
