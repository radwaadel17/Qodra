class ServiceEntity {
  final bool changeOil;
  final String oilType;
  final String kilometers;
  final String dateOfService;
  final String title; 
  final String carName ; 
  final double price ; 

  ServiceEntity({
    required this.price , 
    required this.carName,
    required this.title,
    required this.changeOil,
    required this.oilType,
    required this.kilometers,
    required this.dateOfService,
  });
}
