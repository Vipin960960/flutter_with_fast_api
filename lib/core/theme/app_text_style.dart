import 'package:flutter/material.dart';

import '../constants/app_constants.dart';
import '../constants/app_font_size.dart';

class AppTextStyle {
  // region Poppins
  static TextStyle getBold({
    double fontSize = AppFontSize.headlineMedium,
    Color? color,
    TextDecoration? decoration,
    Color? decorationColor,
    TextOverflow? overflow,
  }) =>
      TextStyle(
        fontSize: fontSize,
        color: color ?? Colors.black,
        fontFamily: AppConstants.fontPoppins,
        fontWeight: FontWeight.w900,
        decoration: decoration,
        decorationColor: decorationColor,
        overflow: overflow,
      );

  static TextStyle getMedium({
    double fontSize = AppFontSize.titleLarge,
    Color? color,
    TextDecoration? decoration,
    Color? decorationColor,
    TextOverflow? overflow,
  }) =>
      TextStyle(
        fontSize: fontSize,
        color: color ?? Colors.black,
        fontFamily: AppConstants.fontPoppins,
        fontWeight: FontWeight.w600,
        decoration: decoration,
        decorationColor: decorationColor,
        overflow: overflow,
      );

  static TextStyle getRegular({
    double fontSize = AppFontSize.titleLarge,
    Color? color,
    TextDecoration? decoration,
    Color? decorationColor,
    TextOverflow? overflow,
  }) =>
      TextStyle(
        fontSize: fontSize,
        color: color ?? Colors.black,
        fontFamily: AppConstants.fontPoppins,
        fontWeight: FontWeight.w400,
        decoration: decoration,
        decorationColor: decorationColor,
        overflow: overflow,
      );

  static TextStyle getThin({
    double fontSize = AppFontSize.titleMedium,
    Color? color,
    TextDecoration? decoration,
    Color? decorationColor,
    TextOverflow? overflow,
  }) =>
      TextStyle(
        fontSize: fontSize,
        color: color,
        fontFamily: AppConstants.fontPoppins,
        fontWeight: FontWeight.w300,
        decoration: decoration,
        decorationColor: decorationColor,
        overflow: overflow,
      );
  // endregion Poppins
}
