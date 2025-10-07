import 'package:educational_auth_app/core/app/app_scaffold_page.dart';
import 'package:educational_auth_app/core/widgets/common_global_button.dart';
import 'package:educational_auth_app/core/widgets/form_input_widgets/password_form_widget.dart';
import 'package:educational_auth_app/core/widgets/form_input_widgets/phone_form_widget.dart';
import 'package:educational_auth_app/di/injection.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/features/connectivity_feature/presentation/logic/connectivity_cubit/connectivity_cubit.dart';
import '../../../../core/helpers/shared.dart';
import '../view_model/login_view_model.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage>
    with SingleTickerProviderStateMixin {
  late final LoginViewModel vm;
  final connectivityVM = getIt<ConnectivityViewModel>();

  @override
  void initState() {
    super.initState();

    vm = getIt<LoginViewModel>();
    vm.initAnimation(this);
  }

  @override
  void dispose() {
    vm.disposeControllers();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: vm,
      child: Consumer<LoginViewModel>(
        builder: (context, value, child) {
          return AppScaffoldPage(
            body: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ScaleTransition(
                      scale: vm.logoScale,
                      child: const FlutterLogo(size: 100),
                    ),
                    getSpaceHeight(40),
                    FadeTransition(
                      opacity: vm.cardFade,
                      child: SlideTransition(
                        position: vm.cardSlide,
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: const BorderRadius.all(
                              Radius.circular(14),
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.05),
                                spreadRadius: 1,
                                blurRadius: 6,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),

                          child: Padding(
                            padding: const EdgeInsets.all(20),
                            child: Form(
                              key: vm.loginForm.formKey,
                              child: Column(
                                children: [
                                  PhoneFormWidget(
                                    phoneController:
                                        vm.loginForm.phoneController,
                                    hintKey: 'Phone',
                                    phoneOnChanged: (value) {
                                      vm.checkValidation();
                                      return value;
                                    },
                                  ),
                                  getSpaceHeight(16),
                                  PasswordFormWidget(
                                    passwordController:
                                        vm.loginForm.passwordController,
                                    hintText: 'Password',
                                    passwordOnChanged: (value) {
                                      vm.checkValidation();
                                      return value;
                                    },
                                  ),
                                  getSpaceHeight(24),
                                  if (vm.errorMessage != null)
                                    Text(
                                      vm.errorMessage!,
                                      style: const TextStyle(
                                        color: Colors.redAccent,
                                      ),
                                    ),
                                  getSpaceHeight(8),
                                  CommonGlobalButton(
                                    buttonText: 'Login',
                                    onPressedFunction: vm.login,
                                    isLoading: vm.isLoading,
                                    isEnable: vm.getIsValidate,
                                  ),
                                  getSpaceHeight(16),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
