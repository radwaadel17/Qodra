import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qodraapp/core/utlis/appImages.dart';
import 'package:qodraapp/core/utlis/app_colors.dart';
import 'package:qodraapp/core/utlis/app_shadow.dart';
import 'package:qodraapp/features/home/domain/entities/work_shop_entity.dart';
import 'package:qodraapp/features/home/presentation/views/widgets/workshop%20view%20body/custom_text_button_workshop.dart';
import 'package:qodraapp/features/home/presentation/views/widgets/workshop%20view%20body/name_opening_workshop%20row.dart';
import 'package:qodraapp/features/home/presentation/views/widgets/workshop%20view%20body/workshop_info_listTile.dart';
import 'package:qodraapp/generated/l10n.dart';

class WorkShopInfoContainer extends StatefulWidget {
  const WorkShopInfoContainer({super.key, required this.workShopEntity});
  final WorkShopEntity workShopEntity;

  @override
  State<WorkShopInfoContainer> createState() => _WorkShopInfoContainerState();
}

class _WorkShopInfoContainerState extends State<WorkShopInfoContainer> {
  String services = '';
  String getAvaliableServices() {
    List<dynamic>? list = widget.workShopEntity.serviceTypes;
    services = list == null ? '' : list.join('_');
    return services;
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getAvaliableServices();
  }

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
            NameAndOpeningRow(
              workshopName: widget.workShopEntity.name!,
            ),
            SizedBox(
              height: 16.h,
            ),
            WorkShopInfoListTile(
              txt1: S.of(context).address,
              txt2: widget.workShopEntity.address!,
              photo: Assets.imagesLocationBlack,
            ),
            WorkShopInfoListTile(
              txt1: S.of(context).phoneNumber,
              txt2: widget.workShopEntity.phoneNumber!,
              photo: Assets.imagesDeviceBlack,
            ),
            WorkShopInfoListTile(
                txt1: S.of(context).whatsapp,
                txt2: widget.workShopEntity.whats!,
                photo: Assets.imagesChatBlack),
            WorkShopInfoListTile(
              txt1: S.of(context).workingHours,
              txt2: '${widget.workShopEntity.workingHours}',
              photo: Assets.imagesTimeBlack,
            ),
            WorkShopInfoListTile(
              txt1: S.of(context).availableServices,
              txt2: services,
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
