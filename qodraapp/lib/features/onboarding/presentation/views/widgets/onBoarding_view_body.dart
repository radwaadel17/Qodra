// ignore: file_names
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qodraapp/core/utlis/screen_size.dart';
import 'package:qodraapp/core/widgets/custom_text_button.dart';
import 'package:qodraapp/features/onboarding/presentation/views/widgets/arrow_icon.dart';
import 'package:qodraapp/features/onboarding/presentation/views/widgets/custom_dots_indicator.dart';
import 'package:qodraapp/features/onboarding/presentation/views/widgets/custom_page_view.dart';
import 'package:qodraapp/features/onboarding/presentation/views/widgets/skip_text.dart';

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

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Stack(
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                height: context.screenHeight * 0.5.h,
                child: CustomPageView(
                  pageController: pageController,
                  onPageChanged: (pageNum) {
                    setState(() {
                      currentPage = pageNum;
                    });
                  },
                ),
              ),
              CustomDotsIndicator(currentPage: currentPage),
            ],
          ),
          Positioned(
            bottom: context.screenHeight * 0.12,
            right: 0,
            left: 0,
            child: CustomTextButton(
                text: 'التالي',
                onPressed: () {
                  _logicOfPageView();
                }),
          ),
          const ArrowIcon(),
          const SkipText(),
        ],
      ),
    );
  }
  //___________________________________________________________

  void _logicOfPageView() {
    if (currentPage < 2) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      debugPrint('end....');
    }
  }
}
