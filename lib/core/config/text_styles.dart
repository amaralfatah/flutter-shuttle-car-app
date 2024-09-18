import 'package:flutter/material.dart';
import 'colors.dart'; 

class AppTextStyles {
  
  static const String fontFamily = 'MyCustomText';

  static const TextStyle heading1 = TextStyle(
    fontFamily: fontFamily,
    fontSize: 24, 
    fontWeight: FontWeight.bold,
    color: AppColors.silverPrimary, 
  );

  static const TextStyle heading2 = TextStyle(
    fontFamily: fontFamily,
    fontSize: 20, 
    fontWeight: FontWeight.bold,
    color: AppColors.blueText, 
  );

  
  static const TextStyle subtitle = TextStyle(
    fontFamily: fontFamily,
    fontSize: 12, 
    fontWeight: FontWeight.normal,
    color: AppColors.secondaryColor, 
  );

  
  static const TextStyle bodyText1 = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14, 
    fontWeight: FontWeight.normal,
    color: AppColors.silverPrimary, 
  );

  static const TextStyle bodyText2 = TextStyle(
    fontFamily: fontFamily,
    fontSize: 12, 
    fontWeight: FontWeight.normal,
    color: AppColors.secondaryColor, 
  );

  
  static const TextStyle linkText = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14, 
    fontWeight: FontWeight.normal,
    color: AppColors.primaryColor, 
    decoration: TextDecoration.underline, 
  );
}
