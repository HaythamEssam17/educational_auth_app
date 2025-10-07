import 'package:dartz/dartz.dart';
import 'package:educational_auth_app/features/auth/data/models/user_model.dart';
import 'package:educational_auth_app/features/auth/domain/entities/login_entity.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/network/error_handling/custom_error.dart';
import '../../domain/repository/auth_reporisoty.dart';
import '../ds/auth_local_ds.dart';
import '../ds/auth_remote_ds.dart';

@Injectable(as: IAuthRepository)
class AuthRepositoryImpl implements IAuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final AuthLocalDataSource local;

  AuthRepositoryImpl(this.remoteDataSource, this.local);

  @override
  Future<Either<CustomError, UserModel>> login(LoginEntity loginEntity) async {
    final user = await remoteDataSource.login(loginEntity);
    if (user.isLeft()) return user;

    final loggedUser = user.getOrElse(() => UserModel());
    await local.cacheUser(loggedUser);

    return user;
  }

  @override
  Future<UserModel?> getCurrentUser() => local.getCachedUser();
}
