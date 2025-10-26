import 'dart:ui';

import 'package:flutter/material.dart';

class AppTheme{
  static const Color white=Color(0xFFFFFFFF);
  static const Color primry=Color(0xFF39A552);
  static const Color blue=Color(0xFF4882CF);
  static const Color red=Color(0xFFC91C22);
  static const Color ban=Color(0xFFED1E79);
  static const Color navy=Color(0xFFCF7E48);
  static const Color yellow=Color(0xFFF2D352);
  static const Color blu=Color(0xFFF2D352);
  static const Color grey=Color(0xFF79828B);
  static ThemeData themeLight=ThemeData(

appBarTheme: AppBarTheme(
  centerTitle: true,
  backgroundColor: primry,
  shape:RoundedRectangleBorder(borderRadius: BorderRadius.only(
    bottomLeft: Radius.circular(40),bottomRight: Radius.circular(40)
  ))
),
    textTheme: TextTheme(
      titleLarge: TextStyle(
        fontSize: 24,fontWeight: FontWeight.bold,
        color: white
      ),
      titleSmall: TextStyle(fontSize: 14,fontWeight: FontWeight.w400,color: primry)
    )
  );


}