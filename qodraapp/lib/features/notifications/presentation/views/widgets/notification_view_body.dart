import 'package:flutter/material.dart';
import 'package:qodraapp/features/notifications/presentation/views/widgets/types_notifaction_item.dart';

class NotificationViewBody extends StatefulWidget {
  const NotificationViewBody({super.key});

  @override
  State<NotificationViewBody> createState() => _NotificationViewBodyState();
}

class _NotificationViewBodyState extends State<NotificationViewBody> {
  int isSelected = 0;
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        children: [
          TypesNotificationRow(
              isSelected: isSelected,
              onTap: (idx) {
                isSelected = idx;
                setState(() {});
              }),
        ],
      ),
    );
  }
}
