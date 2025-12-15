import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:qodraapp/core/errors/faluire.dart';
import 'package:qodraapp/features/home/data/data%20sources/local_data_source.dart';
import 'package:qodraapp/features/home/data/data%20sources/remote_data_source.dart';
import 'package:qodraapp/features/home/domain/entities/cars_info_entity.dart';
import 'package:qodraapp/features/home/domain/entities/user_info_entity.dart';
import 'package:qodraapp/features/home/domain/repos/home_repo.dart';

class HomeRepoImp implements HomeRepo {
  HomeRemoteDataSource remoteDataSource;
  HomeLocalDataSource localDataSource;
  HomeRepoImp({required this.remoteDataSource, required this.localDataSource});

  @override
  Future<Either<Faluire, UserInfoEntity>> getUserInfo(
      {required String id}) async {
    try {
      UserInfoEntity? localResult = localDataSource.fetchUserInfo();
      if (localResult != null) {
        return Right(localResult);
      }
      UserInfoEntity result = await remoteDataSource.getUserInfo(id: id);
      return Right(result);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.FromDioError(e));
      }
      return Left(ServerFailure(errorMessage: e.toString()));
    }
  }

  @override
  Future<Either<Faluire, List<CarsInfoEntity>>> getCarsInfo({required String customerId , required String token , bool?isRefresh}) async{
    try {
      List<CarsInfoEntity>? localResult = localDataSource.fetchCarsInfo();
      if ((isRefresh == false || isRefresh == null) && localResult != null && localResult.isNotEmpty) {
        return Right(localResult);
      }
      var connectivityResult = await Connectivity().checkConnectivity();
      if(connectivityResult == ConnectivityResult.none){
        if(localResult != null && localResult.isNotEmpty){
          return Right(localResult);
        }else{
          return Left(ServerFailure(errorMessage: "No Internet Connection"));
        }
      }
      List<CarsInfoEntity> result = await remoteDataSource.getCarsInfo(customerId: customerId , token: token);
      return Right(result);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.FromDioError(e));
      }
            print('Request failed: ${e.toString()}');
      return Left(ServerFailure(errorMessage: 'Request failed: ${e.toString()}'));
    }
  }
}
