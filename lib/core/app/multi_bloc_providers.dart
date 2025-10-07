import 'package:educational_auth_app/features/auth/presentation/view_model/login_view_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../di/injection.dart';
import '../../features/auth/presentation/view_model/splash_view_model.dart';
import '../features/connectivity_feature/presentation/logic/connectivity_cubit/connectivity_cubit.dart';

class MultiBlocProvidersPage extends StatefulWidget {
  final Widget body;

  const MultiBlocProvidersPage({super.key, required this.body});

  @override
  State<StatefulWidget> createState() => _MultiBlocProvidersPageState();
}

class _MultiBlocProvidersPageState extends State<MultiBlocProvidersPage> {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: getIt<SplashViewModel>()),
        ChangeNotifierProvider.value(value: getIt<LoginViewModel>()),
        ChangeNotifierProvider.value(value: getIt<ConnectivityViewModel>()),
      ],
      child: widget.body,
    );
    // return MultiBlocProvider(
    //   providers: [
    //     ChangeNotifierProvider.value(value: getIt<SplashViewModel>()),
    //     ChangeNotifierProvider.value(value: getIt<LoginViewModel>()),
    //     ChangeNotifierProvider.value(value: getIt<ConnectivityViewModel>()),
    //   ],
    //   child: widget.body,
    // );
  }
}
