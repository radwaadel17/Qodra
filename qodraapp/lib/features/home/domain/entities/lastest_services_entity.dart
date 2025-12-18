class ServiceEntity {
  final String? carModel;
  final double? cost;
  final String? oilType;
  final String? date;
  List<String>? additionalServices;
  int? numberOfKilometers;
  final String? description;
  bool? filterChanged;




  ServiceEntity(
      {
      required this.additionalServices,
      required this.numberOfKilometers , 
      required this.oilType,
      required this.date,
      required this.carModel,
      required this.cost,
      required this.description , 
      required this.filterChanged , 
      });
}
