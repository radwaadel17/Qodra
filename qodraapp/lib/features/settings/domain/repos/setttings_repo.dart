import 'package:dartz/dartz.dart';
import 'package:qodraapp/core/errors/faluire.dart';

abstract class SetttingsRepo {
  Future<Either<Faluire, String>> transferWorkshop(
      {required String token, required String code, required String reason});
}
