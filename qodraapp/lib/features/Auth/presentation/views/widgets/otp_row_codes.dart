import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qodraapp/features/Auth/presentation/views/widgets/square_container_code.dart';

class OtpRowCodes extends StatelessWidget {
  const OtpRowCodes({
    super.key,
    required this.textEditingControllerList,
  });

  final List<TextEditingController> textEditingControllerList;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(
              5,
              (index) => SquareContainerCode(
                  textEditingController: textEditingControllerList[index]))),
    );
  }
}
