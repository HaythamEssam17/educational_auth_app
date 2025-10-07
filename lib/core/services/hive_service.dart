import 'package:hive_flutter/adapters.dart';

import '../../features/auth/data/models/user_model.dart';
import '../constants/local_keys.dart';
import 'service_provider.dart';

class HiveServiceProvider<T> implements ServiceProvider {
  static final HiveServiceProvider _instance = HiveServiceProvider._();

  static HiveServiceProvider get i => _instance;

  HiveServiceProvider._();

  Box<UserModel> get userBox => Hive.box<UserModel>(LocalKeys.userKey);

  @override
  Future<void> register() async {
    await Hive.initFlutter();

    Hive.registerAdapter(UserModelAdapter());

    await Future.wait([_openBox<UserModel>(LocalKeys.userKey)]);
  }

  Future<void> _openBox<T>(boxName) async {
    try {
      if (!Hive.isBoxOpen(boxName)) {
        await Hive.openBox<T>('$boxName');
      }
    } catch (error) {
      await Hive.deleteBoxFromDisk(boxName);
      await Hive.openBox<T>(boxName);
    }
  }

  Future<void> insertWithKey(Box box, dynamic key, T item) async {
    await box.put(key, item);
  }

  Future<T?> getByKey<T>(Box box, dynamic key) async {
    return box.get(key);
  }

  Future<void> update(Box box, dynamic key, T item) async {
    await box.put(key, item);
  }

  Future<void> delete(Box box, dynamic key) async {
    await box.delete(key);
  }

  Future<void> clearAll(Box box) async {
    await box.clear();
  }
}
