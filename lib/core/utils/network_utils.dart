import 'dart:async';
import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';

class NetworkUtils {
  final Connectivity _connectivity = Connectivity();

  /// Stream for real-time internet status
  Stream<bool> get connectionStream =>
      _connectivity.onConnectivityChanged.asyncMap((_) => _hasInternet());

  /// One-time internet check
  Future<bool> get isConnected async => _hasInternet();

  /// Verify actual internet access
  Future<bool> _hasInternet() async {
    try {
      final result = await InternetAddress.lookup('google.com');
      return result.isNotEmpty && result.first.rawAddress.isNotEmpty;
    } catch (_) {
      return false;
    }
  }
}
