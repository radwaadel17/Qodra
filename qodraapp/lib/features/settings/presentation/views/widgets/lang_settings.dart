import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qodraapp/core/utlis/app_text_styles.dart';
import 'package:qodraapp/generated/l10n.dart';
class LangSettings extends StatelessWidget {
  const LangSettings({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:  EdgeInsets.symmetric(horizontal: 16.w , vertical: 16.h),
      child: Row(
        children: [
          Text(S.of(context).language , style: AppTextStyles.text16Medium,)
        ],
      ),
    );
  }
}
