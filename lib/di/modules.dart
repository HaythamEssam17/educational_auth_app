import 'package:dio/dio.dart';
import 'package:educational_auth_app/core/constants/local_keys.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:hive/hive.dart';
import 'package:injectable/injectable.dart';

import '../core/network/dio_client.dart';

@module
abstract class RegisterModule {
  @lazySingleton
  Dio get dio => Dio(
    BaseOptions(
      baseUrl: dotenv.get('base_url'),
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      headers: {'Content-Type': 'multipart/form-data'},
    ),
  )..interceptors.add(LogInterceptor(responseBody: true, requestBody: true));

  @preResolve
  Future<Box> get userBox async {
    final box = await Hive.openBox(LocalKeys.userBox);
    return box;
  }

  @lazySingleton
  DioHelper dioHelper(Dio dio) => DioHelper(dio);
}
