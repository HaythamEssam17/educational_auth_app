import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'core/app/my_app.dart';
import 'core/helpers/shared.dart';
import 'core/network/error_handling/dio_exception.dart';
import 'core/services/service_provider.dart';
import 'di/injection.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();

  /// Initialize the GetIt dependencies
  await configureDependencies();

  /// Initialize .Env Environment to load the file.
  await dotenv.load(fileName: ".env");

  /// Initialize the services
  await initServicesProviders();

  FlutterError.onError = DioExceptions.onFlutterError;

  /// This function is to check the security of the app.
  /*
    [ParamsAppCheck] is a model contains the params we have to check,
    Params default values are equals to false
  */
  checkAppSecurity();

  runApp(const MyApp());
}
