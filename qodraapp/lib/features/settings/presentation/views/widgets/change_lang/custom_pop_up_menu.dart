import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qodraapp/core/cubits/localization_cubit/localization_cubit.dart';
import 'package:qodraapp/core/services/shared_perefrences.dart';
import 'package:qodraapp/core/utlis/app_colors.dart';
import 'package:qodraapp/core/utlis/app_shadow.dart';
import 'package:qodraapp/core/utlis/constants.dart';
import 'package:qodraapp/features/settings/presentation/views/widgets/change_lang/first_item_menu.dart';
import 'package:qodraapp/features/settings/presentation/views/widgets/change_lang/second_item_menu.dart';

class CustomPopUpMenu extends StatefulWidget {
  const CustomPopUpMenu({super.key});

  @override
  State<CustomPopUpMenu> createState() => _CustomPopUpMenuState();
}

class _CustomPopUpMenuState extends State<CustomPopUpMenu> {
  bool isSelected = false;
  late String txt1;
  late String txt2;
  late bool isArabic;
  late String type;
  @override
  void initState() {
    isArabic = SharedPrefs.getBool(arabicPrefsKey);
    txt1 = isArabic ? "العربية" : "English";
    txt2 = isArabic ? "English" : "العربية";
    super.initState();
  }
 
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(8.r),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(10.r),
        boxShadow: const [AppShadows.dropShadow],
      ),
      child: IntrinsicWidth(
        child: Column(
          children: [
            FirstItemMenu(
              visible: () {
                setState(() {
                  isSelected = !isSelected;
                });
              },
              lang: txt1,
            ),
            Visibility(
              visible: isSelected,
              maintainAnimation: true,
              maintainState: true,
              child: SecondItemMenu(
                lang: txt2,
                onTap: () {
                  changeText();
                  changeLang();
                  isSelected = false;
                  setState(() {});
                },
              ),
            )
          ],
        ),
      ),
    );
  }
   void changeText() {
   String tmp = txt2;
   type = txt2 == "العربية" ? "ar" : "en" ;
   txt2 = txt1;
   txt1 = tmp;
  }
  void changeLang() {
    SharedPrefs.setBool(arabicPrefsKey, type == "ar");
     BlocProvider.of<LocalizationCubit>(context)
                      .changeLan(Locale(type));
  }
}
