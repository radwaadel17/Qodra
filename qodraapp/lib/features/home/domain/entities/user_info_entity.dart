import 'package:hive/hive.dart';
part 'user_info_entity.g.dart';

@HiveType(typeId: 0)
class UserInfoEntity {
  @HiveField(0)
  final String name;
  UserInfoEntity({
    required this.name,
  });
}
//
