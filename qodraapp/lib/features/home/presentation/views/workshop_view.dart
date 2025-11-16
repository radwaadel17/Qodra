import 'package:flutter/material.dart';
import 'package:qodraapp/features/home/presentation/views/widgets/workshop%20view%20body%20widgets/workshop_view_body.dart';

class WorkShopView extends StatelessWidget {
  const WorkShopView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: WorkShopViewBody(),
    ) ;
  }
}