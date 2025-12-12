class CarsInfoEntity {
  final int id;
  final String carModel;
  final String make;
  final int year;
  final String plateNumber;
  final String oilType;
  CarsInfoEntity(
   {
    required  this.id,
    required this.make,
    required this.carModel,
    required this.plateNumber,
    required this.oilType,
    required this.year,
  });
}
