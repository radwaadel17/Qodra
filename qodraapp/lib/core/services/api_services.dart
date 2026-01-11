import 'package:dio/dio.dart';
import 'package:qodraapp/core/utlis/constants.dart';

class ApiServices {
  final Dio dio;
  ApiServices(this.dio);

  Future<Response> getData(
      {String? token,
      required String endPoint,
      Map<String, dynamic>? queryParameters}) async {
    Response response = await dio.get(
      '$baseUrl$endPoint',
      queryParameters: queryParameters,
      options: token != null
          ? Options(
              headers: {
                'Authorization': 'Bearer $token',
              },
            )
          : null,
    );
    return response;
  }

  Future<Response> postData({
    required String endPoint,
    required dynamic data,
    required bool isFormData,
    String? token,
    Map<String, dynamic>? queryParameters,
  }) async {
    Response response = await dio.post('$baseUrl$endPoint',
        data: isFormData ? FormData.fromMap(data) : data,
        queryParameters: queryParameters 
        ,
         options: token != null
          ? Options(
              headers: {
                'Authorization': 'Bearer $token',
              },
            )
          : null,
        );
    return response;
  }

  Future<Response> putData({
    required String endPoint,
    required dynamic data,
    required bool isFormData,
    Map<String, dynamic>? queryParameters,
  }) async {
    Response response = await dio.put('$baseUrl$endPoint',
        data: isFormData ? FormData.fromMap(data) : data,
        queryParameters: queryParameters);
    return response;
  }

  Future<Response> patchData({
    required String endPoint,
    required dynamic data,
    required bool isFormData,
    Map<String, dynamic>? queryParameters,
  }) async {
    Response response = await dio.patch('$baseUrl$endPoint',
        data: isFormData ? FormData.fromMap(data) : data,
        queryParameters: queryParameters);
    return response;
  }

  Future<Response> deleteData({
    required String endPoint,
    Map<String, dynamic>? queryParameters,
  }) async {
    Response response =
        await dio.delete('$baseUrl$endPoint', queryParameters: queryParameters);
    return response;
  }
}
