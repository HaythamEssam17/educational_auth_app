import 'package:educational_auth_app/core/constants/local_keys.dart';
import 'package:educational_auth_app/core/services/hive_service.dart';
import 'package:injectable/injectable.dart';

import '../models/user_model.dart';

abstract class AuthLocalDataSource {
  Future<void> cacheUser(UserModel user);
  Future<UserModel?> getCachedUser();
}

@Injectable(as: AuthLocalDataSource)
class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final hive = HiveServiceProvider.i;

  AuthLocalDataSourceImpl();

  @override
  Future<void> cacheUser(UserModel user) async {
    // await box.put(_userKey, user.toJson());
    await hive.insertWithKey(hive.userBox, LocalKeys.userKey, user);

    return;
  }

  @override
  Future<UserModel?> getCachedUser() async {
    final data = await hive.getByKey(hive.userBox, LocalKeys.userKey);
    if (data == null) return null;
    try {
      return UserModel.fromJson(Map<String, dynamic>.from(data as Map));
    } catch (_) {
      return null;
    }
  }
}
