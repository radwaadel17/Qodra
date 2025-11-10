import 'package:flutter/material.dart';
import 'package:qodraapp/core/widgets/custom_app_bar.dart';
import 'package:qodraapp/generated/l10n.dart';

class WorkShopViewBody extends StatelessWidget {
  const WorkShopViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return   Column(
      children: [
      CustomAppBar(txt: S.of(context).workshopDetails), 
      ],
    );
  }
}