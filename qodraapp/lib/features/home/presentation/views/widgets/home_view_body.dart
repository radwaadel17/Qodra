import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qodraapp/features/home/presentation/views/widgets/custom_home_bar.dart';
import 'package:qodraapp/features/home/presentation/views/widgets/workShop_container.dart';
import 'package:qodraapp/generated/l10n.dart';

class HomeViewBody extends StatelessWidget {
  const HomeViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return  SafeArea(
      child:  CustomScrollView(
      slivers: [
         SliverToBoxAdapter(
          child: CustomHomebar(txt:   S.of(context).welcomeHomeAppBar('ايمان'),), 
        ),
        SliverToBoxAdapter(
          child: SizedBox(height:16.h,),
        ),
       const SliverToBoxAdapter(
        child: WorkShopContainer(),
       ),
       
      ],
      ),
    );
  }
}
