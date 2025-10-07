import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';

import '../../../../../helpers/shared.dart';
import '../../../../../network/error_handling/custom_exception.dart';

@Injectable()
class ConnectivityViewModel extends ChangeNotifier {
  final Connectivity _connectivity = Connectivity();

  bool _isConnected = true;
  bool get isConnected => _isConnected;

  bool _isLoading = true;
  bool get isLoading => _isLoading;

  bool? _lastStatus;

  ConnectivityViewModel() {
    _initConnectivityListener();
  }

  void _initConnectivityListener() async {
    try {
      _connectivity.onConnectivityChanged.listen((
        List<ConnectivityResult> result,
      ) async {
        final initialResult = await _connectivity.checkConnectivity();
        final initiallyConnected =
            initialResult.isNotEmpty &&
            initialResult.first != ConnectivityResult.none;

        if (initiallyConnected) {
          _isLoading = false;
          notifyListeners();

          return;
        }

        final connected =
            result.isNotEmpty && result.first != ConnectivityResult.none;
        if (_lastStatus != connected) {
          _isConnected = connected;
          _lastStatus = connected;
          _isLoading = false;
          notifyListeners();
        }
      });
    } on CustomException catch (e) {
      devLog('Failed to check connection: $e');
      _isConnected = false;
      _isLoading = false;
      _lastStatus = null;
      notifyListeners();
    }
  }
}
