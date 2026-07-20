import 'package:fluttertoast/fluttertoast.dart';

import '../../core/theme/app_colors.dart';

class ToastUtils {
  ToastUtils._();

  /// shows an info toast
  static void info(String message) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      timeInSecForIosWeb: 1,
      backgroundColor: AppColors.infoToastBackground,
      textColor: AppColors.infoToastForeground,
      fontSize: 16.0,
    );
  }

  /// shows an error toast
  static void error(String message) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_LONG,
      gravity: ToastGravity.BOTTOM,
      timeInSecForIosWeb: 2,
      backgroundColor: AppColors.errorToastBackground,
      textColor: AppColors.errorToastForeground,
      fontSize: 16.0,
    );
  }

  /// shows a warning toast
  static void warning(String message) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_LONG,
      gravity: ToastGravity.BOTTOM,
      timeInSecForIosWeb: 2,
      backgroundColor: AppColors.warningToastBackground,
      textColor: AppColors.warningToastForeground,
      fontSize: 16.0,
    );
  }

  /// shows a success toast
  static void success(String message) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_LONG,
      gravity: ToastGravity.BOTTOM,
      timeInSecForIosWeb: 2,
      backgroundColor: AppColors.successToastBackground,
      textColor: AppColors.successToastForeground,
      fontSize: 16.0,
    );
  }
}
