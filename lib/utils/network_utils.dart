// import 'package:connectivity_plus/connectivity_plus.dart';

// class NetworkUtils {
//   static Future<bool> hasInternet() async {
//     final connectivityResult = await Connectivity().checkConnectivity();
//     return connectivityResult != ConnectivityResult.none;
//   }
// }

// utils/network_utils.dart
import 'dart:io';

class NetworkUtils {
  static Future<bool> hasInternet() async {
    try {
      final result = await InternetAddress.lookup('google.com');
      return result.isNotEmpty && result[0].rawAddress.isNotEmpty;
    } catch (_) {
      return false;
    }
  }
}