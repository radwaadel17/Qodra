import 'package:dartz/dartz.dart';
import 'package:qodraapp/core/errors/faluire.dart';
import 'package:qodraapp/features/home/data/models/user_info_model.dart';

abstract class HomeRepo{
  Future<Either<Faluire , UserInfoModel>> getUserInfo() ; 
}