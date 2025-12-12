import 'package:dio/dio.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:qodraapp/core/services/api_services.dart';
import 'package:qodraapp/core/utlis/constants.dart';
import 'package:qodraapp/features/home/data/models/user_info_model.dart';
import 'package:qodraapp/features/home/domain/entities/user_info_entity.dart';

abstract class HomeRemoteDataSource {
  Future<UserInfoEntity> getUserInfo({required String id});
  Future<List<UserInfoEntity>> getCarsInfo({required String customerId , required String token});
}

class HomeRemoteDataSourceImpl implements HomeRemoteDataSource {
  ApiServices apiServices;
  HomeRemoteDataSourceImpl({required this.apiServices});
  @override
  Future<UserInfoEntity> getUserInfo({required String id}) async {
    Response response =
        await apiServices.getData(
          queryParameters: {
            'userId' : id
          } ,
          endPoint: '/api/User/GetUserById');
    var box = Hive.box<UserInfoEntity>(userInfoDataKeyBox);
    Map<String, dynamic> data = response.data['message'];
    UserInfoModel userInfoModel = UserInfoModel.fromJson(data);
    box.put(userInfoDataKey, userInfoModel);
    return userInfoModel;
  }
  
  @override
  Future<List<UserInfoEntity>> getCarsInfo({required String customerId , required String token})  async{
    Response response = await apiServices.getData(
      token: token,
      queryParameters: {
        'UserId' : customerId
      },
      endPoint: '/api/Car/GetAllCarsForUser');
     List<Map<String , dynamic>> data = response.data['data'];
     List<UserInfoEntity> cars = getCarsData(data);  
     return cars ;    
  }
}
//-----------------------------------------------------------------------
List<UserInfoEntity> getCarsData(List<Map<String , dynamic>> data) {
    List<UserInfoEntity> cars = [];
     for(int i = 0 ; i < data.length ; i++) {
        cars.add(UserInfoModel.fromJson(data[i]));
     }
  return cars;
}
