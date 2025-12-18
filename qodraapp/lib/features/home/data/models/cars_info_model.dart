import 'package:qodraapp/features/home/domain/entities/cars_info_entity.dart';

class CarsInfoModel extends CarsInfoEntity {
  final int currentKm;
  final String customerId;
  CarsInfoModel({
    required super.id,
    required super.carModel,
    required super.make,
    required super.year,
    required super.plateNumber,
    required super.oilType,
    required this.currentKm,
    required this.customerId,
  });

  @override
  String toString() {
    return '(id: $id, carModel: $carModel, make: $make, year: $year, plateNumber: $plateNumber, currentKm: $currentKm, oilType: $oilType, customerId: $customerId)';
  }

  factory CarsInfoModel.fromJson(Map<String, dynamic> json) {
    return CarsInfoModel(
      id: json['id'],
      carModel: json['carModel'],
      make: json['make'],
      year: json['year'],
      plateNumber: json['plateNumber'],
      currentKm: json['currentKm'],
      oilType: json['oilType'],
      customerId: json['customerId'],
    );
  }
}
