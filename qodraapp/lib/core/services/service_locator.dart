import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:qodraapp/core/services/api_services.dart';
import 'package:qodraapp/features/Auth/data/data%20sources/remote_data_source.dart';
import 'package:qodraapp/features/Auth/data/repos/auth_repo_imp.dart';
import 'package:qodraapp/features/home/data/data%20sources/remote_data_source.dart';
import 'package:qodraapp/features/home/data/repos/fetch_data_repo_imp.dart';

final getIt = GetIt.instance;

void setup() {
  getIt.registerSingleton<AuthRepoImp>(
      AuthRepoImp(RemoteDataSourceImp(ApiServices(Dio()))));
  getIt.registerSingleton<HomeRepoImp>(HomeRepoImp(
      remoteDataSource: RemoteDataSourceImpl(apiServices: ApiServices(Dio()))));
}
