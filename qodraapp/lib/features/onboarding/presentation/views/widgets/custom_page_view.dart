import 'package:flutter/material.dart';
import 'package:qodraapp/features/onboarding/presentation/views/widgets/page_view_item.dart';

class CustomPageView extends StatelessWidget {
  const CustomPageView({super.key});

  @override
  Widget build(BuildContext context) {
    return  PageView(
      children:const [
          PageViewItem(),
      ],
    );
  }
}