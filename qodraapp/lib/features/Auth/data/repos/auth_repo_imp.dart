import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:qodraapp/core/errors/faluire.dart';
import 'package:qodraapp/features/Auth/data/data%20sources/remote_data_source.dart';
import 'package:qodraapp/features/Auth/domain/repos/auth_repo.dart';

class AuthRepoImp implements AuthRepo {
  final RemoteDataSource remoteDataSource;
  AuthRepoImp(this.remoteDataSource);
  @override
  Future<Either<Faluire, String>> signIn(
      {required String phoneNum, required String password}) async {
    try {
      String token =
          await remoteDataSource.signIn(phoneNum: phoneNum, password: password);
      return right(token);
    } catch (e) {
      if (e is DioException) {
        return left(ServerFailure.FromDioError(e));
      }
      return left(ServerFailure(errorMessage: e.toString()));
    }
  }
}
