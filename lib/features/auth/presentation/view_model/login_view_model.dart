import 'dart:async';

import 'package:educational_auth_app/core/utils/forms/login_form.dart';
import 'package:educational_auth_app/core/utils/forms/utils_shared_forms.dart';
import 'package:educational_auth_app/features/auth/domain/entities/login_entity.dart';
import 'package:educational_auth_app/features/auth/domain/usecases/login_usecase.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/helpers/debouncer.dart';
import '../../../../core/helpers/shared.dart';
import '../../data/models/user_model.dart';

@Injectable()
class LoginViewModel extends ChangeNotifier {
  final LoginUseCase loginUserUseCase;

  LoginViewModel(this.loginUserUseCase);

  late AnimationController controller;
  late Animation<double> logoScale;
  late Animation<Offset> cardSlide;
  late Animation<double> cardFade;

  bool isLoading = false;
  bool _isValidate = false;
  bool passwordToggle = true;
  String? errorMessage;
  String? mobileID;
  UserModel? user;

  final _debouncer = Debouncer(delay: const Duration(milliseconds: 400));

  bool get getIsValidate => _isValidate;

  LoginForm loginForm = Forms.login;

  LoginEntity get loginEntity => LoginEntity(
    phone: loginForm.phoneController.text,
    password: loginForm.passwordController.text,
    type: 'child',
    notificationID:
        '${loginForm.phoneController.text}_${DateTime.now().toIso8601String()}',
    mobileID: mobileID!,
    mobileType: 'apk/${getDeviceType()}',
  );

  void initAnimation(TickerProvider vsync) {
    controller = AnimationController(
      vsync: vsync,
      duration: const Duration(milliseconds: 1400),
    );

    logoScale = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween(
          begin: 0.0,
          end: 1.12,
        ).chain(CurveTween(curve: Curves.easeOut)),
        weight: 70,
      ),
      TweenSequenceItem(
        tween: Tween(
          begin: 1.12,
          end: 1.0,
        ).chain(CurveTween(curve: Curves.elasticOut)),
        weight: 30,
      ),
    ]).animate(controller);

    cardSlide = Tween<Offset>(
      begin: const Offset(0, 0.4),
      end: Offset.zero,
    ).chain(CurveTween(curve: Curves.easeOutQuart)).animate(controller);

    cardFade = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).chain(CurveTween(curve: Curves.easeIn)).animate(controller);

    controller.forward();
  }

  void disposeControllers() {
    controller.dispose();
    loginForm.dispose();
  }

  void togglePassword() {
    passwordToggle = !passwordToggle;
    notifyListeners();
  }

  void checkValidation() {
    _isValidate =
        loginForm.phoneController.text.isNotEmpty &&
        loginForm.passwordController.text.isNotEmpty;

    notifyListeners();
  }

  Future<void> login() async {
    _debouncer.run(() async {
      mobileID = await getDeviceId();

      isLoading = true;
      notifyListeners();

      try {
        var result = await loginUserUseCase(loginEntity);

        result.fold((l) => errorMessage = l.errorMassage!, (r) {
          user = r;
        });
      } catch (e) {
        errorMessage = e.toString();
      }

      isLoading = false;
      notifyListeners();
    });
  }
}
