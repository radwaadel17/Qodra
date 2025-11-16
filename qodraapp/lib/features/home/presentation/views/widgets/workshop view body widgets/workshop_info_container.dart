import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qodraapp/core/utlis/appImages.dart';
import 'package:qodraapp/core/utlis/app_colors.dart';
import 'package:qodraapp/core/utlis/app_shadow.dart';
import 'package:qodraapp/features/home/presentation/views/widgets/workshop%20view%20body%20widgets/custom_text_button_workshop.dart';
import 'package:qodraapp/features/home/presentation/views/widgets/workshop%20view%20body%20widgets/name_opening_workshop%20row.dart';
import 'package:qodraapp/features/home/presentation/views/widgets/workshop%20view%20body%20widgets/workshop_info_listTile.dart';
import 'package:qodraapp/generated/l10n.dart';

class WorkShopInfoContainer extends StatelessWidget {
  const WorkShopInfoContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(10.r),
          boxShadow: const [AppShadows.dropShadow],
        ),
        child: Column(
          children: [
            const NameAndOpeningRow(
              workshopName: 'ورشة أوتو فيكس للخدمات',
              isOpenNow: false,
            ),
            SizedBox(
              height: 16.h,
            ),
            WorkShopInfoListTile(
              txt1: S.of(context).address,
              txt2: 'مدينة نصر، القاهرة',
              photo: Assets.imagesLocationBlack,
            ),
            WorkShopInfoListTile(
              txt1: S.of(context).phoneNumber,
              txt2: '+20123456789',
              photo: Assets.imagesDeviceBlack,
            ),
            WorkShopInfoListTile(
                txt1: S.of(context).whatsapp,
                txt2: '+20123456789',
                photo: Assets.imagesChatBlack),
            WorkShopInfoListTile(
              txt1: S.of(context).workingHours,
              txt2: '9:00 ص - 10:00 م',
              photo: Assets.imagesTimeBlack,
            ),
            WorkShopInfoListTile(
              txt1: S.of(context).availableServices,
              txt2:
                  'صيانة شاملة – تغيير زيوت وفلاتر – فحص أعطال – غسيل وتلميع – صيانة تكييف',
              photo: Assets.imagesServicesBlack,
            ),
            SizedBox(
              height: 10.h,
            ),
            Divider(
              endIndent: 30.w,
              indent: 30.w,
              color: AppColors.main,
              thickness: 1, // سمك الخط
            ),
            SizedBox(
              height: 10.h,
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Row(
                children: [
                  Expanded(
                      child: CustomTextButtonWorkshop(
                    txt: S.of(context).call,
                    onPressed: () {},
                    photo: Assets.imagesDeviceBlack,
                  )),
                  Expanded(
                      child: CustomTextButtonWorkshop(
                    txt: S.of(context).whatsapp,
                    onPressed: () {},
                    photo: Assets.imagesChatBlack,
                  )),
                ],
              ),
            ),
            SizedBox(
              height: 32.h,
            ),
          ],
        ),
      ),
    );
  }
}
