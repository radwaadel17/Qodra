import 'package:dartz/dartz.dart';
import 'package:qodraapp/core/errors/faluire.dart';
import 'package:qodraapp/features/home/domain/entities/user_info_entity.dart';

abstract class HomeRepo{
  Future<Either<Faluire , UserInfoEntity>> getUserInfo({required String id}) ; 
}