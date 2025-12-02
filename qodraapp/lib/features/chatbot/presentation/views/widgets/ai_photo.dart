import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qodraapp/core/utlis/appImages.dart';

class AiPhoto extends StatelessWidget {
  const AiPhoto({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentDirectional.topStart,
      child: SizedBox(
          height: 39.94.h,
          width: 39.94.w,
          child: Image.asset(Assets.imagesAi)),
    );
  }
}

