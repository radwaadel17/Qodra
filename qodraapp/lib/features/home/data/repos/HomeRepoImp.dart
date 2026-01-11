import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:qodraapp/core/errors/faluire.dart';
import 'package:qodraapp/core/services/network_info.dart';
import 'package:qodraapp/core/services/shared_perefrences.dart';
import 'package:qodraapp/core/utlis/constants.dart';
import 'package:qodraapp/features/home/data/data%20sources/local_data_source.dart';
import 'package:qodraapp/features/home/data/data%20sources/remote_data_source.dart';
import 'package:qodraapp/features/home/domain/entities/cars_info_entity.dart';
import 'package:qodraapp/features/home/domain/entities/service_entity.dart';
import 'package:qodraapp/features/home/domain/entities/user_info_entity.dart';
import 'package:qodraapp/features/home/domain/entities/work_shop_entity.dart';
import 'package:qodraapp/features/home/domain/repos/home_repo.dart';

class HomeRepoImp implements HomeRepo {
  HomeRemoteDataSource remoteDataSource;
  HomeLocalDataSource localDataSource;
  NetworkInfo networkInfo;
  HomeRepoImp(
      {required this.remoteDataSource,
      required this.localDataSource,
      required this.networkInfo});

  @override
  Future<Either<Faluire, UserInfoEntity>> getUserInfo(
      {required String id , bool? isRefresh}) async {
    try {
       UserInfoEntity? localResult = localDataSource.fetchUserInfo();
       if ((isRefresh == false || isRefresh == null) &&
          localResult != null &&
          localResult.name.isNotEmpty) {
        return Right(localResult);
      }
      if (!await networkInfo.hasInternet()) {
        return localResult != null && localResult.name.isNotEmpty
            ? Right(localResult)
            : Left(ServerFailure(errorMessage: "No Internet Connection"));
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

  //--------------------------------------------------------

  @override
  Future<Either<Faluire, List<CarsInfoEntity>>> getCarsInfo({
    required String customerId,
    required String token,
    bool? isRefresh,
  }) async {
    try {
      List<CarsInfoEntity>? localResult = localDataSource.fetchCarsInfo();

      if ((isRefresh == false || isRefresh == null) &&
          localResult != null &&
          localResult.isNotEmpty) {
        return Right(localResult);
      }

      if (!await networkInfo.hasInternet()) {
        return localResult != null && localResult.isNotEmpty
            ? Right(localResult)
            : Left(ServerFailure(errorMessage: "No Internet Connection"));
      }

      List<CarsInfoEntity> result = await remoteDataSource.getCarsInfo(
          customerId: customerId, token: token);
      return Right(result);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.FromDioError(e));
      }
      return Left(
          ServerFailure(errorMessage: 'Request failed: ${e.toString()}'));
    }
  }

  //--------------------------------------------------------

  @override
  Future<Either<Faluire, List<ServiceEntity>>> getLatestServicesInfo(
      {required String userId, bool? isRefresh}) async {
    try {
      List<ServiceEntity>? localResult = localDataSource.fetchServicesInfo();
      if ((isRefresh == false || isRefresh == null) &&
          localResult != null &&
          localResult.isNotEmpty) {
        return Right(localResult);
      }
      if (!await networkInfo.hasInternet()) {
        return localResult != null && localResult.isNotEmpty
            ? Right(localResult)
            : Left(ServerFailure(errorMessage: "No Internet Connection"));
      }
      List<ServiceEntity> sessionsList =
          await remoteDataSource.getLatestServicesInfo(userId: userId);
     // debugPrint('changed filter :  ${sessionsList[0].filterChanged}');
      return right(sessionsList);
    } catch (e) {
      if (e is DioException) {
        return left(ServerFailure.FromDioError(e));
      }
      return left(ServerFailure(errorMessage: e.toString()));
    }
  }

  //--------------------------------------------------------

  @override
  Future<Either<Faluire, WorkShopEntity>> getWorkShopInfo(
      {required String token, bool? isRefresh}) async {
    try {
      WorkShopEntity? localResult = localDataSource.fetchWorkShopInfo();
      if ((isRefresh == false || isRefresh == null) && localResult != null) {
        return Right(localResult);
      }
      if (!await networkInfo.hasInternet()) {
        return localResult != null
            ? Right(localResult)
            : Left(ServerFailure(errorMessage: "No Internet Connection"));
      }
      WorkShopEntity workShopEntity =
          await remoteDataSource.getWorkShopInfo(token: token);
      if(workShopEntity.name != null){
       SharedPrefs.setString(workShopNameKey, workShopEntity.name!);
      }
      return right(workShopEntity);
    } catch (e) {
      if (e is DioException) {
        return left(ServerFailure.FromDioError(e));
      }
      return left(ServerFailure(errorMessage: e.toString()));
    }
  }

  @override
  Future<Either<Faluire, List<ServiceEntity>>> getLatestServicesInfoOfCar(
      {required String token, required int carId}) async {
    try {
      List<ServiceEntity>? localResult =
          localDataSource.fetchServicesInfoOfCar();
      if (localResult != null && localResult.isNotEmpty) {
        return right(localResult);
      } 
      List<ServiceEntity> sessionsList = await remoteDataSource
          .getLatestServicesInfoOfCar(token: token, carId: carId);
      return right(sessionsList);
    } catch (e) {
      if (e is DioException) {
        return left(ServerFailure.FromDioError(e));
      }
      return left(ServerFailure(errorMessage: e.toString()));
    }
  }
}
