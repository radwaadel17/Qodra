import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:qodraapp/core/utlis/appImages.dart';
import 'package:qodraapp/core/utlis/app_colors.dart';
import 'package:qodraapp/core/utlis/app_routes_name.dart';
import 'package:qodraapp/core/utlis/app_text_styles.dart';
import 'package:qodraapp/core/widgets/custom_app_bar.dart';
import 'package:qodraapp/core/widgets/custom_text_button.dart';
import 'package:qodraapp/features/settings/presentation/views/widgets/workshop_transfer/custom_text_field_transferTo.dart';
import 'package:qodraapp/features/settings/presentation/views/widgets/workshop_transfer/work_shop_transfer_desc.dart';
import 'package:qodraapp/features/settings/presentation/views/widgets/workshop_transfer/workshop_name_trans.dart';
import 'package:qodraapp/generated/l10n.dart';

class WorkShopTransferViewBody extends StatefulWidget {
  const WorkShopTransferViewBody({super.key});

  @override
  State<WorkShopTransferViewBody> createState() =>
      _WorkShopTransferViewBodyState();
}

class _WorkShopTransferViewBodyState extends State<WorkShopTransferViewBody> {
  final GlobalKey<FormState> formKey = GlobalKey();
  AutovalidateMode autovalidateMode = AutovalidateMode.disabled;
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Form(
        key: formKey,
        autovalidateMode: autovalidateMode,
        child: Column(
          children: [
            CustomAppBar(txt: S.of(context).workshop_transfer_title),
            const WorkshopTransferDesc(),
            SizedBox(
              height: 16.h,
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Container(
                decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(10.r),
                    border: Border.all(color: AppColors.main, width: 1)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 20.h,
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: Text(
                        S.of(context).from_workshop,
                        style: AppTextStyles.text14Medium,
                      ),
                    ),
                    SizedBox(
                      height: 10.h,
                    ),
                    const WorkShopNameTrans(
                      name: 'اوتو فيكس للخدمات',
                    ),
                    SizedBox(
                      height: 25.h,
                    ),
                    Center(child: SvgPicture.asset(Assets.imagesTransfer)),
                    SizedBox(
                      height: 25.h,
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: Text(
                        S.of(context).to_workshop,
                        style: AppTextStyles.text14Medium,
                      ),
                    ),
                    SizedBox(
                      height: 10.h,
                    ),
                    CustomTextFieldTransfer(
                      txt: S.of(context).search_workshop_placeholder,
                      suffixImage: Assets.imagesSearch,
                    ),
                    SizedBox(
                      height: 30.h,
                    ),
                    CustomTextFieldTransfer(
                      txt: S.of(context).reason_placeholder,
                      edgeInsets: EdgeInsets.symmetric(
                          horizontal: 16.w, vertical: 40.h),
                    ),
                    SizedBox(
                      height: 30.h,
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: CustomTextButton(
                          text: S.of(context).transfer_button,
                          onPressed: () {
                            if (formKey.currentState!.validate()) {
                              formKey.currentState!.save();
                              Navigator.pushNamed(context, RoutesName.workShopPendingReviewTransfer);
                            } else {
                              setState(() {
                                autovalidateMode = AutovalidateMode.always;
                              });

                            }
                          }),
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
