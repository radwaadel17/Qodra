import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qodraapp/core/utlis/constants.dart';
import 'package:qodraapp/core/widgets/error_widget.dart';

class CustomErrorsWidgets extends StatelessWidget {
  const CustomErrorsWidgets(
      {super.key,
      this.onPressed,
      required this.txt1,
      required this.txt2,
      required this.photo});
  final void Function()? onPressed;
  final String txt1;
  final String txt2;
  final String photo;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: edgeInsets,
      child: Container(
        decoration: boxDecoration,
        child: Padding(
          padding: EdgeInsets.all(16.r),
          child: ErrorWidgetUi(txt1: txt1, txt2: txt2, photo: photo),
        ),
      ),
    );
  }
}
