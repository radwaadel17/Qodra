import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qodraapp/core/functions/show_warning_dialog.dart';
import 'package:qodraapp/core/utlis/app_routes_name.dart';
import 'package:qodraapp/core/utlis/constants.dart';
import 'package:qodraapp/core/widgets/custom_text_button.dart';
import 'package:qodraapp/features/home/presentation/views/widgets/rank%20container/rank_container.dart';
import 'package:qodraapp/features/settings/presentation/views/widgets/app_rights_and_version.dart';
import 'package:qodraapp/features/settings/presentation/views/widgets/lang_and_addtional_settings_container.dart';
import 'package:qodraapp/features/settings/presentation/views/widgets/notifications_settings_container.dart';
import 'package:qodraapp/generated/l10n.dart';
import 'package:flutter/material.dart';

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
            padding: EdgeInsets.symmetric(vertical: 8.h),
            child: const RankContainer(noOfVisits: '5'),
          )),
        ),
        const SliverToBoxAdapter(
          child: NotificationSettingsContainer(),
        ),
        const SliverToBoxAdapter(
          child: LangAndAddetionalSettingsContainer(),
        ),
        SliverToBoxAdapter(
          child: SizedBox(
            height: 32.h,
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: edgeInsets,
            child: CustomTextButton(
              text: S.of(context).logout,
              onPressed: () {
                logout(context);
              },
              isOutlined: true,
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: SizedBox(
            height: 32.h,
          ),
        ),
        const AppRightsVersion(
          version: '1.0.0',
        ),
      ],
    );
  }

  //-----------------------------------
  void logout(BuildContext context) {
    showWarningDialog(
      context,
      reject: () {
        Navigator.pop(context);
      },
      accept: () {
        Navigator.pop(context);
        Navigator.pop(context);
        Navigator.pushReplacementNamed(context, RoutesName.signInScreen);
      },
      txt: S.of(context).logout_confirm,
    );
  }
}
