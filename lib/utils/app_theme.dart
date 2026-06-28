import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData lightTheme=ThemeData(
    scaffoldBackgroundColor: Colors.transparent,

    bottomNavigationBarTheme: BottomNavigationBarThemeData(

      showSelectedLabels: true,
      showUnselectedLabels: false,

      selectedLabelStyle: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: Colors.white
      ),


    ),

    appBarTheme: AppBarTheme(
      centerTitle: true,
      backgroundColor: Colors.black,
      iconTheme: IconThemeData(

      ),
    ),
  );

  static ThemeData darkTheme=ThemeData(
    scaffoldBackgroundColor: Colors.transparent,

    bottomNavigationBarTheme: BottomNavigationBarThemeData(

      showSelectedLabels: true,
      showUnselectedLabels: false,

      selectedLabelStyle: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: Colors.white
      ),


    ),

    appBarTheme: AppBarTheme(
      centerTitle: true,
      backgroundColor: Colors.black,
      iconTheme: IconThemeData(

      ),
    ),
  );


}