import 'package:flutter/material.dart';
import 'package:qodraapp/features/home/presentation/views/widgets/car%20details%20view%20body%20widgets/car_details_view_body.dart';

class CarDetailsView extends StatelessWidget {
  const CarDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: CarDetailsViewBody(),
    );
  }
}