import 'dart:async';

import 'package:educational_auth_app/core/constants/local_keys.dart';
import 'package:educational_auth_app/core/helpers/shared_texts.dart';
import 'package:educational_auth_app/core/services/hive_service.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/routers/app_route.dart';
import '../../../../core/routers/route_names.dart';
import '../../data/models/user_model.dart';

@Injectable()
class SplashViewModel extends ChangeNotifier {
  final hive = HiveServiceProvider.i;

  bool isLoading = false;

  Future<void> checkLoginStatus() async {
    isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 2));

    final user = await hive.getByKey(hive.userBox, LocalKeys.userKey);

    isLoading = false;
    notifyListeners();

    if (user != null && user.isNotEmpty) {
      SharedText.userModel = UserModel.fromJson(user);
      Timer(
        const Duration(milliseconds: 2500),
        () => router.goNamed(RouteNames.home),
      );
    } else {
      Timer(
        const Duration(milliseconds: 2500),
        () => router.goNamed(RouteNames.login),
      );
    }
  }
}
