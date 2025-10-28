
import 'package:flutter/material.dart';
import 'package:qodraapp/core/utlis/appImages.dart';
import 'package:qodraapp/features/onboarding/domain/entities/on_boarding_entity.dart';
import 'package:qodraapp/features/onboarding/presentation/views/widgets/page_view_item.dart';

class CustomPageView extends StatelessWidget {
  const CustomPageView(
      {super.key,
      required this.pageController,
      required this.onPageChanged,
      });
  final PageController pageController;
  final Function(int)? onPageChanged;
  @override
  Widget build(BuildContext context) {
    return PageView(
      controller: pageController,
      onPageChanged: onPageChanged,
      reverse: true,
      children: [
        PageViewItem(
            onBoardingEntity: OnBoardingEntity(
                img: Assets.imagesOnboardingImageOne,
                title: 'حافظ على جاهزية سيارتك دايمًا',
                subtitle:
                    ' تابع مواعيد الصيانة وتأكد إن سيارتك دايمًا في أفضل أداء.')),
        PageViewItem(
            onBoardingEntity: OnBoardingEntity(
                img: Assets.imagesOnboardingImageTwo,
                title: 'اعرف كل تفاصيل سيارتك في لحظة',
                subtitle:
                    ' شوف الكيلومترات، نوع الزيت، وحالة السيارة بسهولة وفي أي وقت.')),
        PageViewItem(
            onBoardingEntity: OnBoardingEntity(
                img: Assets.imagesOnboardingImageThree,
                title: 'تذكيرات ذكية وعروض مميزة',
                subtitle:
                    'استقبل تنبيهات قبل موعد تغيير الزيت واستفد من عروض الولاء الخاصة بيك.')),
      ],
    );
  }
}
