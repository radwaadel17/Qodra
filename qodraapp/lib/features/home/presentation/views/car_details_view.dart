import 'package:flutter/material.dart';
import 'package:qodraapp/features/home/domain/entities/cars_info_entity.dart';
import 'package:qodraapp/features/home/presentation/views/widgets/car%20details%20view%20body/car_details_view_body.dart';

class CarDetailsView extends StatelessWidget {
  const CarDetailsView({super.key, required this.carsInfoEntity});
  final CarsInfoEntity carsInfoEntity;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CarDetailsViewBody(
        carsInfoEntity: carsInfoEntity,
      ),
    );
  }
}
