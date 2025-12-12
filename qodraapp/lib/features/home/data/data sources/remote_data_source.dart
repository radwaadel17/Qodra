import 'package:dio/dio.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:qodraapp/core/services/api_services.dart';
import 'package:qodraapp/core/utlis/constants.dart';
import 'package:qodraapp/features/home/data/models/user_info_model.dart';
import 'package:qodraapp/features/home/domain/entities/user_info_entity.dart';

abstract class HomeRemoteDataSource {
  Future<UserInfoEntity> getUserInfo({required String id});
}

class HomeRemoteDataSourceImpl implements HomeRemoteDataSource {
  ApiServices apiServices;
  HomeRemoteDataSourceImpl({required this.apiServices});
  @override
  Future<UserInfoEntity> getUserInfo({required String id}) async {
    Response response =
        await apiServices.getData(endPoint: '/api/User/GetUserById?userId=$id');
    var box = Hive.box<UserInfoEntity>(userInfoDataKeyBox);
    Map<String, dynamic> data = response.data['message'];
    UserInfoModel userInfoModel = UserInfoModel.fromJson(data);
    box.put(userInfoDataKey, userInfoModel);
    return userInfoModel;
  }
}
