import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qodraapp/features/home/presentation/views/widgets/rank%20container/rank_container.dart';
import 'package:qodraapp/features/settings/presentation/views/widgets/notifications_settings_container.dart';

class SettingsViewBody extends StatelessWidget {
  const SettingsViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        SliverToBoxAdapter(
          child: SafeArea(
              child: Padding(
            padding: EdgeInsets.symmetric(vertical: 16.h),
            child: const RankContainer(noOfVisits: '5'),
          )),
        ),
        const SliverToBoxAdapter(
          child: NotificationSettingsContainer(),
        )
      ],
    );
  }
}





