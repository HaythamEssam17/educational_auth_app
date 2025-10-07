import 'package:dartz/dartz.dart';
import 'package:educational_auth_app/features/auth/data/models/user_model.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/network/error_handling/custom_error.dart';
import '../entities/login_entity.dart';
import '../repository/auth_reporisoty.dart';

@Injectable()
class LoginUseCase {
  final IAuthRepository repository;

  LoginUseCase(this.repository);

  Future<Either<CustomError, UserModel>> call(LoginEntity loginEntity) async {
    return await repository.login(loginEntity);
  }
}
