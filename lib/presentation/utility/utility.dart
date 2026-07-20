import 'package:flutter/foundation.dart';
// import 'package:logger/logger.dart';

class CommonUtil {
  // static final Logger _logger = Logger();

  static void log(String message) {
    if (kDebugMode) {
      // _logger.d(message);
      print(
          "***********Log************Log**********Log************Log************Log**********Log************");
      print(message);
    }
  }

  static void error(String message, [dynamic error]) {
    if (kDebugMode) {
      // _logger.e(message, error: error, stackTrace: StackTrace.current);
      print(
          "*********************** Error *************************************** Error **********************");
      print(message);
      print("Error: ");
      print(error);
    }
  }
}
