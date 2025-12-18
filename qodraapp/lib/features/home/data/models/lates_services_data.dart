import 'package:qodraapp/features/home/domain/entities/lastest_services_entity.dart';

class LatesServicesData extends LastServisesEntity {
  int id;
  String userName;
  bool filterChanged;
  int kmReading;
  int? nextChange;
  String description;
  String workShopId;

  LatesServicesData({
    required this.id,
    required this.userName,
    required this.filterChanged,
    required this.kmReading,
    required this.nextChange,
    required this.description,
    required this.workShopId,
    required super.additionalServices,
    required super.date,
    required super.oilType,
    required super.numberOfKilometers,
    required super.carModel,
    required super.cost,
  });

  factory LatesServicesData.fromMap(Map<String, dynamic> data) {
    return LatesServicesData(
      id: data['id'] as int,
      date: data['date'],
      userName: data['userName'] as String,
      kmReading: data['kmReading'] as int,
      numberOfKilometers: data['numberOfKilometers'] as int?,
      filterChanged: data['filterChanged'] as bool,
      additionalServices:
          List<String>.from(data['additionalServices'] as List<dynamic>? ?? []),
      nextChange: data['nextChange'] as int?,
      description: data['description'] as String,
      cost: data['const'],
      carModel: data['carModel'],
      workShopId: data['workShopId'] as String,
      oilType: data['oilType'] as String? ?? '',
    );
  }
}
