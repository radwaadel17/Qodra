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

  // Flags to track if data has been fetched from network in this app session
  bool _hasFetchedUserInfo = false;
  bool _hasFetchedCarsInfo = false;
  bool _hasFetchedServicesInfo = false;
  bool _hasFetchedWorkShopInfo = false;
  

  HomeRepoImp({
    required this.remoteDataSource,
    required this.localDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Faluire, UserInfoEntity>> getUserInfo({
    required String id,
    bool? isRefresh,
  }) async {
    try {
      if (!_hasFetchedUserInfo || isRefresh == true) {
        if (!await networkInfo.hasInternet()) {
          UserInfoEntity? localResult = localDataSource.fetchUserInfo();
          return localResult != null && localResult.name.isNotEmpty
              ? Right(localResult)
              : Left(ServerFailure(errorMessage: "No Internet Connection"));
        }
        UserInfoEntity result = await remoteDataSource.getUserInfo(id: id);
        _hasFetchedUserInfo = true;
        return Right(result);
      }

      UserInfoEntity? localResult = localDataSource.fetchUserInfo();
      if (localResult != null && localResult.name.isNotEmpty) {
        return Right(localResult);
      } else {
        if (!await networkInfo.hasInternet()) {
          return Left(ServerFailure(errorMessage: "No Internet Connection"));
        }
        UserInfoEntity result = await remoteDataSource.getUserInfo(id: id);
        _hasFetchedUserInfo = true;
        return Right(result);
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
    bool? isRefresh,
  }) async {
    try {
      if (!_hasFetchedCarsInfo || isRefresh == true) {
        if (!await networkInfo.hasInternet()) {
          List<CarsInfoEntity>? localResult = localDataSource.fetchCarsInfo();
          return localResult != null && localResult.isNotEmpty
              ? Right(localResult)
              : Left(ServerFailure(errorMessage: "No Internet Connection"));
        }
        List<CarsInfoEntity> result = await remoteDataSource.getCarsInfo(
          customerId: customerId,
          token: token,
        );
        _hasFetchedCarsInfo = true;
        return Right(result);
      }

      List<CarsInfoEntity>? localResult = localDataSource.fetchCarsInfo();
      if (localResult != null && localResult.isNotEmpty) {
        return Right(localResult);
      } else {
        if (!await networkInfo.hasInternet()) {
          return Left(ServerFailure(errorMessage: "No Internet Connection"));
        }
        List<CarsInfoEntity> result = await remoteDataSource.getCarsInfo(
          customerId: customerId,
          token: token,
        );
        _hasFetchedCarsInfo = true;
        return Right(result);
      }
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.FromDioError(e));
      }
      return Left(ServerFailure(errorMessage: 'Request failed: ${e.toString()}'));
    }
  }

  //--------------------------------------------------------
  @override
  Future<Either<Faluire, List<ServiceEntity>>> getLatestServicesInfo({
    required String userId,
    bool? isRefresh,
  }) async {
    try {
      if (!_hasFetchedServicesInfo || isRefresh == true) {
        if (!await networkInfo.hasInternet()) {
          List<ServiceEntity>? localResult = localDataSource.fetchServicesInfo();
          return localResult != null && localResult.isNotEmpty
              ? Right(localResult)
              : Left(ServerFailure(errorMessage: "No Internet Connection"));
        }
        List<ServiceEntity> sessionsList =
            await remoteDataSource.getLatestServicesInfo(userId: userId);
        _hasFetchedServicesInfo = true;
        return Right(sessionsList);
      }

      List<ServiceEntity>? localResult = localDataSource.fetchServicesInfo();
      if (localResult != null && localResult.isNotEmpty) {
        return Right(localResult);
      } else {
        if (!await networkInfo.hasInternet()) {
          return Left(ServerFailure(errorMessage: "No Internet Connection"));
        }
        List<ServiceEntity> sessionsList =
            await remoteDataSource.getLatestServicesInfo(userId: userId);
        _hasFetchedServicesInfo = true;
        return Right(sessionsList);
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
  Future<Either<Faluire, WorkShopEntity>> getWorkShopInfo({
    required String token,
    bool? isRefresh,
  }) async {
    try {
      if (!_hasFetchedWorkShopInfo || isRefresh == true) {
        if (!await networkInfo.hasInternet()) {
          WorkShopEntity? localResult = localDataSource.fetchWorkShopInfo();
          return localResult != null
              ? Right(localResult)
              : Left(ServerFailure(errorMessage: "No Internet Connection"));
        }
        WorkShopEntity workShopEntity =
            await remoteDataSource.getWorkShopInfo(token: token);
        if (workShopEntity.name != null) {
          SharedPrefs.setString(workShopNameKey, workShopEntity.name!);
        }
        _hasFetchedWorkShopInfo = true;
        return Right(workShopEntity);
      }

      WorkShopEntity? localResult = localDataSource.fetchWorkShopInfo();
      if (localResult != null) {
        return Right(localResult);
      } else {
        if (!await networkInfo.hasInternet()) {
          return Left(ServerFailure(errorMessage: "No Internet Connection"));
        }
        WorkShopEntity workShopEntity =
            await remoteDataSource.getWorkShopInfo(token: token);
        if (workShopEntity.name != null) {
          SharedPrefs.setString(workShopNameKey, workShopEntity.name!);
        }
        _hasFetchedWorkShopInfo = true;
        return Right(workShopEntity);
      }
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.FromDioError(e));
      }
      return Left(ServerFailure(errorMessage: e.toString()));
    }
  }

  @override
  Future<Either<Faluire, List<ServiceEntity>>> getLatestServicesInfoOfCar({
    required String token,
    required int carId,
  }) async {
    try {
      if(!await networkInfo.hasInternet()){
        return Left(ServerFailure(errorMessage: "No Internet Connection"));
      }
      List<ServiceEntity> sessionsList = await remoteDataSource
          .getLatestServicesInfoOfCar(token: token, carId: carId);
      return Right(sessionsList);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.FromDioError(e));
      }
      return Left(ServerFailure(errorMessage: e.toString()));
    }
  }
}