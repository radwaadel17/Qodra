import 'package:dio/dio.dart';
import 'package:qodraapp/core/services/api_services.dart';
import 'package:qodraapp/features/home/data/models/user_info_model.dart';
import 'package:qodraapp/features/home/domain/entities/user_info_entity.dart';

abstract class RemoteDataSource {
  Future<UserInfoEntity> getUserInfo({required String id});
}

class RemoteDataSourceImpl implements RemoteDataSource {
  ApiServices apiServices ; 
  RemoteDataSourceImpl({required this.apiServices});
  @override
  Future<UserInfoEntity> getUserInfo({required String id}) async {
    Response response = await apiServices.getData(endPoint: '/api/User/GetUserById?userId=$id');
    Map<String, dynamic> data = response.data['message'];
    UserInfoModel userInfoModel = UserInfoModel.fromJson(data);
    return userInfoModel;
  }
}
