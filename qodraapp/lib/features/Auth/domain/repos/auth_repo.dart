import 'package:dartz/dartz.dart';
import 'package:qodraapp/core/errors/faluire.dart';

abstract class AuthRepo {
  Future<Either<Faluire, String>> signIn(
      {required String phoneNum, required String password , required String fcmToken , required String deviceId});
}
