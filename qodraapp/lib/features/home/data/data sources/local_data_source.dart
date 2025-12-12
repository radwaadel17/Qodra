import 'package:hive/hive.dart';
import 'package:qodraapp/core/utlis/constants.dart';
import 'package:qodraapp/features/home/domain/entities/cars_info_entity.dart';
import 'package:qodraapp/features/home/domain/entities/user_info_entity.dart';

abstract class HomeLocalDataSource {
  UserInfoEntity? fetchUserInfo();
  List<CarsInfoEntity>? fetchCarsInfo();
}

class HomeLocalDataSourceImpl implements HomeLocalDataSource {
  @override
  UserInfoEntity? fetchUserInfo() {
    var UserInfobox = Hive.box<UserInfoEntity>(userInfoDataKeyBox);
    return UserInfobox.get(userInfoDataKey);
  }
  
  @override
  List<CarsInfoEntity>? fetchCarsInfo() {
    var CarsInfobox = Hive.box<CarsInfoEntity>(carsInfoDataKeyBox);
    return CarsInfobox.values.toList();
  }
  
  
}
