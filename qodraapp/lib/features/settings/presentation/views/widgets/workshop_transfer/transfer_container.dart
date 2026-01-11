import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:qodraapp/core/functions/show_success_dialog.dart';
import 'package:qodraapp/core/functions/show_warning_dialog.dart';
import 'package:qodraapp/core/utlis/appImages.dart';
import 'package:qodraapp/core/utlis/app_colors.dart';
import 'package:qodraapp/core/utlis/app_routes_name.dart';
import 'package:qodraapp/core/widgets/custom_text_button.dart';
import 'package:qodraapp/features/settings/presentation/views/widgets/workshop_transfer/custom_text_field_transferTo.dart';
import 'package:qodraapp/features/settings/presentation/views/widgets/workshop_transfer/section_title.dart';
import 'package:qodraapp/features/settings/presentation/views/widgets/workshop_transfer/workshop_name_trans.dart';
import 'package:qodraapp/generated/l10n.dart';

class TransferContainer extends StatefulWidget {
  const TransferContainer({super.key});

  @override
  State<TransferContainer> createState() => _TransferContainerState();
}

class _TransferContainerState extends State<TransferContainer> {
  final GlobalKey<FormState> formKey = GlobalKey();
  AutovalidateMode autovalidateMode = AutovalidateMode.disabled;
  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      autovalidateMode: autovalidateMode,
      child: Padding(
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
              SectionTitle(
                title: S.of(context).from_workshop,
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
              SectionTitle(
                title: S.of(context).to_workshop,
              ),
              SizedBox(
                height: 10.h,
              ),
              CustomTextFieldTransfer(
                txt: S.of(context).search_workshop_placeholder,
                suffixImage: Assets.imagesSearch,
                maxLines: 1,
              ),
              SizedBox(
                height: 30.h,
              ),
              CustomTextFieldTransfer(
                txt: S.of(context).reason_placeholder,
                edgeInsets:
                    EdgeInsets.symmetric(horizontal: 16.w, vertical: 40.h),
                maxLines: 2,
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
                        transfer(context);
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
    );
  }

  //-------------------------------------------------
  void transfer(BuildContext context) {
    showWarningDialog(
      context,
      accept: () {
        Navigator.pop(context);
        showSuccessDialog(
          context,
          accept: () {
            Navigator.pushNamed(context, RoutesName.acceptRequestView);
          },
          txt: S.of(context).transfer_request_sent,
        );
      },
      reject: () {
        Navigator.pop(context);
      },
      txt: S.of(context).transfer_warning,
    );
  }
}
