import 'package:hive/hive.dart';
import 'package:qodraapp/core/utlis/constants.dart';
import 'package:qodraapp/features/home/domain/entities/user_info_entity.dart';

abstract class HomeLocalDataSource {
   UserInfoEntity? fetchUserInfo();
}

class HomeLocalDataSourceImpl implements HomeLocalDataSource {
  @override
  UserInfoEntity? fetchUserInfo() {
    var UserInfobox = Hive.box<UserInfoEntity>(userInfoDataKeyBox);
    return UserInfobox.get(userInfoDataKeyBox);
  }
}
