import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:qodraapp/core/utlis/app_text_styles.dart';
import 'package:qodraapp/core/functions/style_text_field.dart';
import 'package:qodraapp/generated/l10n.dart';

class CustomTextFieldTransfer extends StatefulWidget {
  const CustomTextFieldTransfer({
    super.key,
    required this.txt,
    this.suffixImage,
    this.textEditingController,
    this.onChanged,
    this.edgeInsets, required this.maxLines,
  });
  final String txt;
  final String? suffixImage;
  final TextEditingController? textEditingController;
  final void Function(String)? onChanged;
  final EdgeInsets? edgeInsets;
  final int maxLines ; 
  @override
  State<CustomTextFieldTransfer> createState() =>
      _CustomTextFieldTransferState();
}

class _CustomTextFieldTransferState extends State<CustomTextFieldTransfer> {
  bool isObscured = true;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: 16.w,
      ),
      child: TextFormField(
        maxLines: widget.maxLines,
        controller: widget.textEditingController,
        // ignore: body_might_complete_normally_nullable
        validator: (value) {
          if (value == null || value.trim().isEmpty == true) {
            return S.of(context).requiredField;
          }
        },
        onChanged: widget.onChanged,
        decoration: InputDecoration(
            contentPadding: widget.edgeInsets ?? EdgeInsets.all(8.r),
            hintText: widget.txt,
            suffixIconConstraints: BoxConstraints(
              maxHeight: 40.h,
              maxWidth: 40.w,
            ),
            suffixIcon: widget.suffixImage == null
                ? null
                : SizedBox(
                    height: 27.h,
                    width: 27.w,
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 5.w),
                      child: SvgPicture.asset(
                        widget.suffixImage!,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
            hintStyle: AppTextStyles.text14Regular,
            enabledBorder: styleTextField(),
            focusedBorder: styleTextField(),
            disabledBorder: styleTextField(),
            errorBorder: styleTextFieldError(),
            focusedErrorBorder: styleTextFieldError(),
            errorStyle: AppTextStyles.text12Regular ,
            
            //
            ),
      ),
    );
  }
}
