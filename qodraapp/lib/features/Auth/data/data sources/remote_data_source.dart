import 'package:dio/dio.dart';
import 'package:qodraapp/core/services/api_services.dart';

abstract class RemoteDataSource {
  Future<String> signIn({required String phoneNum, required String password});
}

class RemoteDataSourceImp implements RemoteDataSource {
  final ApiServices apiServices;
  RemoteDataSourceImp(this.apiServices);
  @override
  Future<String> signIn(
      {required String phoneNum, required String password}) async {
    Response response = await apiServices.postData(
        endPoint: '/api/User/LoginUser',
        data: {
          'password': password,
          'phone': phoneNum,
        },
        isFormData: false);
    return response.data['token'];
  }
}
