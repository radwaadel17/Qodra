import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qodraapp/core/functions/error_bar_function.dart';
import 'package:qodraapp/core/services/secure_prefs.dart';
import 'package:qodraapp/core/utlis/app_colors.dart';
import 'package:qodraapp/core/utlis/constants.dart';
import 'package:qodraapp/features/notifications/domain/entites/notification_entity.dart';
import 'package:qodraapp/features/notifications/presentation/manager/notification_cubit.dart/notification_cubit.dart';
import 'package:qodraapp/features/notifications/presentation/manager/notification_cubit.dart/notification_states.dart';
import 'package:qodraapp/features/notifications/presentation/views/widgets/emptyData.dart';
import 'package:qodraapp/features/notifications/presentation/views/widgets/loading_list_widget.dart';
import 'package:qodraapp/features/notifications/presentation/views/widgets/notification_item.dart';
import 'package:qodraapp/features/notifications/presentation/views/widgets/types_notifaction_item.dart';

class NotificationViewBody extends StatefulWidget {
  const NotificationViewBody({super.key});

  @override
  State<NotificationViewBody> createState() => _NotificationViewBodyState();
}

class _NotificationViewBodyState extends State<NotificationViewBody> {
  int isSelected = 0;
  String? token = '';
Color get notificationColor {
  switch (isSelected) {
    case 1:
      return AppColors.goldRank;
    case 2:
      return AppColors.green;
    case 3:
      return AppColors.darkGray;
    default:
      return AppColors.main;
  }
}
 Future<void> fetchData() async {
  token = await SecurePrefs.getString(tokenSecureKey);

  if (token != null && token!.isNotEmpty && mounted) {
    BlocProvider.of<NotificationCubit>(context)
        .getNotificationsData(
      notificationType: isSelected, // 0
      token: token!,
    );
  }
}

  @override
  void initState() {
    super.initState();
    fetchData();
  }
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TypesNotificationRow(
            isSelected: isSelected,
            onTap: (idx) {
              isSelected = idx;
              setState(() {});
              if(token != null ){
              BlocProvider.of<NotificationCubit>(context).getNotificationsData(notificationType: idx , token: token! );
              }
            }),
        BlocConsumer<NotificationCubit, NotificationState>(
  listener: (context, state) {
    if(state is NotificationError){
      buildErrorBar(context, state.message);
    }
  },
  builder: (context, state) {
    List<NotificationEntity> list = [];

    if (state is NotificationLoading) {
      return LoadingWidgetList(color: notificationColor ,);
    }

    if (state is NotificationSuccess) {
      list = state.Notifications;
      if (list.isEmpty) {
        return const EmptyNotifications();
      }
    }

    return Expanded(
      child: RefreshIndicator(
        color: AppColors.main,
        onRefresh: () async {
          if (token != null) {
            BlocProvider.of<NotificationCubit>(context)
                .getNotificationsData(
              notificationType: isSelected,
              token: token!,
            );
          }
        },
        child: ListView.builder(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.zero,
          itemCount: list.length,
          itemBuilder: (context, index) {
            return NotificationItem(
              txt: list[index].txt,
              color: notificationColor ,
            );
          },
        ),
      ),
    );
  },
)
      ],
    );
  }
}
