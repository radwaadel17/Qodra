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
      {required String id}) async {
    try {
      final bool hasInternet = await networkInfo.hasInternet();
      if (hasInternet) {
        final UserInfoEntity result =
            await remoteDataSource.getUserInfo(id: id);
        return Right(result);
      } else {
        final UserInfoEntity? localResult = localDataSource.fetchUserInfo();
        if (localResult != null ) {
          return Right(localResult );
        }
        return Left(
          ServerFailure(errorMessage: "No Internet Connection"),
        );
      }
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
  }) async {
    try {
      bool hasInternet = await networkInfo.hasInternet();

      if (hasInternet) {
        List<CarsInfoEntity> result = await remoteDataSource.getCarsInfo(
            customerId: customerId, token: token);
        return Right(result);
      } else {
        List<CarsInfoEntity>? localResult = localDataSource.fetchCarsInfo();
        if (localResult != null && localResult.isNotEmpty) {
          return Right(localResult);
        }
      }
      return Left(ServerFailure(errorMessage: "No Internet Connection"));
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
      {required String userId}) async {
    try {
      bool hasInternet = await networkInfo.hasInternet();
      if (hasInternet) {
        List<ServiceEntity> sessionsList =
            await remoteDataSource.getLatestServicesInfo(userId: userId);
        return right(sessionsList);
      } else {
        List<ServiceEntity>? localResult = localDataSource.fetchServicesInfo();
        if (localResult != null && localResult.isNotEmpty) {
          return right(localResult);
        }
      }
      return Left(ServerFailure(errorMessage: "No Internet Connection"));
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
      {required String token}) async {
    try {
      bool hasInternet = await networkInfo.hasInternet();
      if (hasInternet) {
        WorkShopEntity workShopEntity =
            await remoteDataSource.getWorkShopInfo(token: token);
        if (workShopEntity.name != null) {
          SharedPrefs.setString(workShopNameKey, workShopEntity.name!);
          return right(workShopEntity);
        }
      } else {
        WorkShopEntity? localResult = localDataSource.fetchWorkShopInfo();
        if (localResult != null ) {
          return right(localResult);
        }
      }
      return Left(ServerFailure(errorMessage: "No Internet Connection"));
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
      bool hasInternet = await networkInfo.hasInternet();
      if (hasInternet) {
        List<ServiceEntity> sessionsList = await remoteDataSource
            .getLatestServicesInfoOfCar(token: token, carId: carId);
        return right(sessionsList);
      } else {
        List<ServiceEntity>? localResult =
            localDataSource.fetchServicesInfoOfCar();
        if (localResult != null && localResult.isNotEmpty) {
          return right(localResult);
        }
      }
      return Left(ServerFailure(errorMessage: "No Internet Connection"));
    } catch (e) {
      if (e is DioException) {
        return left(ServerFailure.FromDioError(e));
      }
      return left(ServerFailure(errorMessage: e.toString()));
    }
  }
}
