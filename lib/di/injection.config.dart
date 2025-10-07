// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:educational_auth_app/core/features/connectivity_feature/presentation/logic/connectivity_cubit/connectivity_cubit.dart'
    as _i780;
import 'package:educational_auth_app/core/network/dio_client.dart' as _i745;
import 'package:educational_auth_app/di/modules.dart' as _i712;
import 'package:educational_auth_app/features/auth/data/ds/auth_local_ds.dart'
    as _i649;
import 'package:educational_auth_app/features/auth/data/ds/auth_remote_ds.dart'
    as _i1035;
import 'package:educational_auth_app/features/auth/data/reporitory_impl/auth_repository_impl.dart'
    as _i228;
import 'package:educational_auth_app/features/auth/domain/repository/auth_reporisoty.dart'
    as _i53;
import 'package:educational_auth_app/features/auth/domain/usecases/login_usecase.dart'
    as _i66;
import 'package:educational_auth_app/features/auth/presentation/view_model/login_view_model.dart'
    as _i971;
import 'package:educational_auth_app/features/auth/presentation/view_model/splash_view_model.dart'
    as _i357;
import 'package:get_it/get_it.dart' as _i174;
import 'package:hive/hive.dart' as _i979;
import 'package:injectable/injectable.dart' as _i526;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule();
    await gh.factoryAsync<_i979.Box<dynamic>>(
      () => registerModule.userBox,
      preResolve: true,
    );
    gh.factory<_i780.ConnectivityViewModel>(
      () => _i780.ConnectivityViewModel(),
    );
    gh.factory<_i357.SplashViewModel>(() => _i357.SplashViewModel());
    gh.lazySingleton<_i361.Dio>(() => registerModule.dio);
    gh.factory<_i649.AuthLocalDataSource>(
      () => _i649.AuthLocalDataSourceImpl(),
    );
    gh.lazySingleton<_i745.DioHelper>(
      () => registerModule.dioHelper(gh<_i361.Dio>()),
    );
    gh.factory<_i1035.AuthRemoteDataSource>(
      () => _i1035.AuthRemoteDataSourceImpl(),
    );
    gh.factory<_i53.IAuthRepository>(
      () => _i228.AuthRepositoryImpl(
        gh<_i1035.AuthRemoteDataSource>(),
        gh<_i649.AuthLocalDataSource>(),
      ),
    );
    gh.factory<_i66.LoginUseCase>(
      () => _i66.LoginUseCase(gh<_i53.IAuthRepository>()),
    );
    gh.factory<_i971.LoginViewModel>(
      () => _i971.LoginViewModel(gh<_i66.LoginUseCase>()),
    );
    return this;
  }
}

class _$RegisterModule extends _i712.RegisterModule {}
