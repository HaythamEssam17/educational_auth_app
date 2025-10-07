import 'package:dartz/dartz.dart';
import 'package:educational_auth_app/core/network/error_handling/custom_error.dart';
import 'package:educational_auth_app/features/auth/data/models/user_model.dart';

import '../entities/login_entity.dart';

abstract class IAuthRepository {
  Future<Either<CustomError, UserModel>> login(LoginEntity loginEntity);
  Future<UserModel?> getCurrentUser();
}
