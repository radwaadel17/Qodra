// ignore: file_names
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qodraapp/core/utlis/screen_size.dart';
import 'package:qodraapp/core/widgets/custom_text_button.dart';
import 'package:qodraapp/features/onboarding/presentation/views/widgets/custom_page_view.dart';
import 'package:qodraapp/features/onboarding/presentation/views/widgets/page_view_item.dart';

class OnBoardingViewBody extends StatefulWidget {
  const OnBoardingViewBody({super.key});

  @override
  State<OnBoardingViewBody> createState() => _OnBoardingViewBodyState();
}

class _OnBoardingViewBodyState extends State<OnBoardingViewBody> {
  PageController pageController = PageController();
  int currentPage = 0;

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  _logicOfPageView() {
    if (currentPage < 2) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      debugPrint('end....');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
            child: CustomPageView(
          pageController: pageController,
          onPageChanged: (pageNum) {
            setState(() {
              currentPage = pageNum;
            });
          },
        )),
        CustomDotsIndicator(
          currentPage: currentPage,
        ),
        SizedBox(
          height: 46.h,
          width: context.screenWidth * 0.9,
          child: CustomTextButton(
            text: 'التالي',
            onPressed: () {
              _logicOfPageView();
            },
          ),
        ),
        SizedBox(
          height: context.screenHeight * 0.1,
        )
        //buttom
      ],
    );
  }
}
