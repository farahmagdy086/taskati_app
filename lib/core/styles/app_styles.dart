import 'package:flutter/material.dart';
import 'package:taskati_app/core/constants/app_colors.dart';

class AppStyles {
 
  static TextStyle base({
    double size = 14,
    FontWeight weight = FontWeight.w400,
    Color? color,
    double height = 1.2,
  }) {
    return TextStyle(
      fontFamily: 'Poppins',
      fontSize: size,
      fontWeight: weight,
      color: color ?? AppColors.black,
      height: height,
    );
  }

 
  static TextStyle s26({
    Color? color,
    FontWeight weight = FontWeight.w700,
  }) {
    return base(
      size: 26,
      weight: weight,
      color: color,
    );
  }

  static TextStyle s24({
    Color? color,
    FontWeight weight = FontWeight.w600,
  }) {
    return base(
      size: 24,
      weight: weight,
      color: color,
    );
  }

  static TextStyle s20({
    Color? color,
    FontWeight weight = FontWeight.w600,
  }) {
    return base(
      size: 20,
      weight: weight,
      color: color,
    );
  }


  static TextStyle s18({
    Color? color,
    FontWeight weight = FontWeight.w600,
  }) {
    return base(
      size: 18,
      weight: weight,
      color: color,
    );
  }

  static TextStyle s16({
    Color? color,
    FontWeight weight = FontWeight.w500,
  }) {
    return base(
      size: 16,
      weight: weight,
      color: color,
    );
  }

  static TextStyle s14({
    Color? color,
    FontWeight weight = FontWeight.w400,
  }) {
    return base(
      size: 14,
      weight: weight,
      color: color ?? AppColors.grey,
    );
  }

  static TextStyle s12({
    Color? color,
    FontWeight weight = FontWeight.w400,
  }) {
    return base(
      size: 12,
      weight: weight,
      color: color ?? AppColors.grey,
    );
  }
}