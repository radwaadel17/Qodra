import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:qodraapp/core/functions/show_warning_dialog.dart';
import 'package:qodraapp/core/services/secure_prefs.dart';
import 'package:qodraapp/core/services/shared_perefrences.dart';
import 'package:qodraapp/core/utlis/appImages.dart';
import 'package:qodraapp/core/utlis/app_colors.dart';
import 'package:qodraapp/core/utlis/constants.dart';
import 'package:qodraapp/core/widgets/custom_text_button.dart';
import 'package:qodraapp/features/settings/presentation/manager/transfer%20workshop%20cubit/transfer_cubit.dart';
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
  TextEditingController codeController = TextEditingController();
  TextEditingController reasonController = TextEditingController();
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
               WorkShopNameTrans(
                name: SharedPrefs.getString(workShopNameKey),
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
                textEditingController: codeController,
                txt: S.of(context).search_workshop_placeholder,
                maxLines: 1,
              ),
              SizedBox(
                height: 30.h,
              ),
              CustomTextFieldTransfer(
                textEditingController: reasonController,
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
                        //transferWorkshop(code: codeController.text, reason: reasonController.text);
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
 
  void transferWorkshop({required String code , required String reason}) async {
    String? token = await SecurePrefs.getString(tokenSecureKey);
    if(token != null){
      // ignore: use_build_context_synchronously
      BlocProvider.of<TransferCubit>(context).transferWorkshop(
        token: token,
        code: code,
        reason: reason
      );
    }
  }
  //-------------------------------------------------
  void transfer(BuildContext context) {
    FocusScope.of(context).unfocus();
    showWarningDialog(
      context,
      accept: () {
        Navigator.pop(context);
        transferWorkshop(code: codeController.text, reason: reasonController.text);
      },
      reject: () {
        Navigator.pop(context);
      },
      txt: S.of(context).transfer_warning,
    );
  }
}
