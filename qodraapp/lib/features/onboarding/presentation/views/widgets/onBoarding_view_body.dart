// ignore: file_names
import 'package:flutter/material.dart';
import 'package:qodraapp/features/onboarding/presentation/views/widgets/custom_page_view.dart';

class OnBoardingViewBody extends StatelessWidget {
  const OnBoardingViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        Expanded(child: CustomPageView()),
        //dots indicator
        //buttom
      ],
     );
  }
}