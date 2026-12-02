import 'package:connectivity_plus/connectivity_plus.dart';

class TNetworkManager {
  /// true if the phone has Wi-Fi or mobile data
  static Future<bool> isConnected() async {
    final result = await Connectivity().checkConnectivity();
    return !result.contains(ConnectivityResult.none);
  }
}