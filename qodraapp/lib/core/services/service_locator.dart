import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:qodraapp/core/services/api_services.dart';
import 'package:qodraapp/core/services/network_info.dart';
import 'package:qodraapp/features/Auth/data/data%20sources/remote_data_source.dart';
import 'package:qodraapp/features/Auth/data/repos/auth_repo_imp.dart';
import 'package:qodraapp/features/chatbot/data/data%20sources/remote_data_source.dart';
import 'package:qodraapp/features/chatbot/data/repos/ai_repo_imp.dart';
import 'package:qodraapp/features/home/data/data%20sources/local_data_source.dart';
import 'package:qodraapp/features/home/data/data%20sources/remote_data_source.dart';
import 'package:qodraapp/features/home/data/repos/HomeRepoImp.dart';
final getIt = GetIt.instance;

void setup() {
  // ---------- Core ----------
  getIt.registerLazySingleton<Dio>(() => Dio());

  getIt.registerLazySingleton<ApiServices>(
    () => ApiServices(getIt<Dio>()),
  );

  getIt.registerLazySingleton<NetworkInfo>(
    () => NetworkInfo(), 
     );

  // ---------- Repos ----------
  getIt.registerLazySingleton<AuthRepoImp>(
    () => AuthRepoImp(RemoteDataSourceImp(getIt<ApiServices>())),
  );

  getIt.registerLazySingleton<HomeRepoImp>(
    () => HomeRepoImp(
      remoteDataSource: HomeRemoteDataSourceImpl(apiServices: getIt<ApiServices>()),
      localDataSource: HomeLocalDataSourceImpl(),
      networkInfo: getIt<NetworkInfo>(), 
    ),
  );

  getIt.registerLazySingleton<AiRepoImp>(
    () => AiRepoImp(RemoteDataSourceImpAi(getIt<ApiServices>())),
  );
}
