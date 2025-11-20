import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qodraapp/features/notifications/domain/entites/notification_container_entity.dart';
import 'package:qodraapp/features/notifications/presentation/views/widgets/notification_type_container.dart';

class NotificationViewBody extends StatefulWidget {
  const NotificationViewBody({super.key});

  @override
  State<NotificationViewBody> createState() => _NotificationViewBodyState();
}

class _NotificationViewBodyState extends State<NotificationViewBody> {
  int isSelected = 0;
  @override
  Widget build(BuildContext context) {
    return  SingleChildScrollView(
      child: Column(
        children: [
          SingleChildScrollView(
            clipBehavior: Clip.none,
            scrollDirection: Axis.horizontal,
            child: Padding(
              padding:  EdgeInsets.symmetric(horizontal: 16.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: getNotifactionItems(context).asMap().entries.map((entry) {
                  return GestureDetector(
                    onTap: (){
                      isSelected = entry.key ; 
                      setState(() {
                        
                      });
                    },
                    child: NotificationTypeContainer(
                      isChecked: isSelected == entry.key ,
                      text: entry.value.title,
                      icon: entry.value.icon,
                    ),
                  );
                }).toList(
              )
              ),
            ),
          ),
        ],
      ),
    );
  }
}

