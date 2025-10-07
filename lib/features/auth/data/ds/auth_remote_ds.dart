import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;
import 'package:injectable/injectable.dart';

import '../../../../core/network/dio_base_execute.dart';
import '../../../../core/network/error_handling/custom_error.dart';
import '../../domain/entities/login_entity.dart';
import '../models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<Either<CustomError, UserModel>> login(LoginEntity loginEntity);
}

@Injectable(as: AuthRemoteDataSource)
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  AuthRemoteDataSourceImpl();

  @override
  Future<Either<CustomError, UserModel>> login(LoginEntity loginEntity) async {
    // return executeAndHandleError(() async {
    //   var baseUrl = dotenv.get('base_url');
    //   var loginUrl = dotenv.get('login_url');
    //   var dio = getIt<DioHelper>();
    //
    //   Map<String, String> data = {
    //     "email_or_phone": loginEntity.phone.toString(),
    //     "password": loginEntity.password.toString(),
    //     "type": loginEntity.type.toString(),
    //     "noti_id": loginEntity.notificationID.toString(),
    //     "mobile_id": loginEntity.mobileID.toString(),
    //     "\"mobile_type": loginEntity.mobileType.toString(),
    //   };
    //
    //   var url = baseUrl + loginUrl;
    //
    //   var response = await dio.postData(url: url, data: data.toString());
    //
    //   final jDecode = jsonDecode(response.data);
    //
    //   if (jDecode['status'] == true && jDecode['data'] != null) {
    //     return UserModel.fromJson(jDecode['data']);
    //   } else {
    //     throw Exception(jDecode['message'] ?? 'Login failed');
    //   }
    // });

    return executeAndHandleError(() async {
      var baseUrl = dotenv.get('base_url');
      var loginUrl = dotenv.get('login_url');

      var url = Uri.parse(baseUrl + loginUrl);

      var data = jsonEncode(<String, dynamic>{
        "email_or_phone": loginEntity.phone,
        "password": loginEntity.password,
        "type": loginEntity.type,
        "noti_id": loginEntity.notificationID,
        "mobile_id": loginEntity.mobileID,
        "mobile_type": loginEntity.mobileType,
      });

      final response = await http.post(
        url,
        body: data,
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
      );

      print('STATUS CODE: ${response.statusCode}');
      print('BODY: ${response.body}');
      print('HEADERS SENT: ${response.request?.headers}');
      print('DATA SENT: $data');

      final jDecode = jsonDecode(response.body);

      if (jDecode['status'] == true && jDecode['data'] != null) {
        return UserModel.fromJson(jDecode['data']);
      }

      throw Exception(jDecode['message'] ?? 'Login failed');
    });
  }
}
