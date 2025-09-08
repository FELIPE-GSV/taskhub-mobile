// app_themes.dart
import 'package:flutter/material.dart';

final lightTheme = ThemeData(
  useMaterial3: true,
  colorScheme: ColorScheme.fromSeed(
    seedColor: const Color(0xFF005AC1),
    brightness: Brightness.light,
  ),
  scaffoldBackgroundColor: Colors.transparent,
  bottomNavigationBarTheme: const BottomNavigationBarThemeData(
    backgroundColor: Colors.white,
    elevation: 1,
    selectedLabelStyle: TextStyle(fontWeight: FontWeight.bold),
    unselectedLabelStyle: TextStyle(fontWeight: FontWeight.bold),
    unselectedItemColor: Colors.grey,
    selectedItemColor: Color.fromRGBO(101, 139, 255, 1),
  ),
  appBarTheme: const AppBarTheme(
    backgroundColor: Colors.white,
    surfaceTintColor: Colors.white,
    elevation: 2,
    centerTitle: false,
    titleSpacing: 0,
  ),
  textTheme: TextTheme(
    labelSmall: TextStyle(color: Colors.blue),
    labelMedium: TextStyle(color: Colors.black),
    labelLarge: TextStyle(color: Colors.blue),
  ),
  cardColor: Colors.white,
);

final darkTheme = ThemeData(
  useMaterial3: true,
  colorScheme: ColorScheme.fromSeed(
    seedColor: const Color(0xFF005AC1),
    brightness: Brightness.dark,
  ),
  scaffoldBackgroundColor: Colors.transparent,
  bottomNavigationBarTheme: const BottomNavigationBarThemeData(
    backgroundColor: Color.fromRGBO(32, 36, 49, 1),
    elevation: 2,
    unselectedItemColor: Colors.grey,
    selectedLabelStyle: TextStyle(fontWeight: FontWeight.bold),
    unselectedLabelStyle: TextStyle(fontWeight: FontWeight.bold),
    selectedItemColor: Color.fromRGBO(43, 127, 255, 1),
  ),
  appBarTheme: const AppBarTheme(
    backgroundColor: Color.fromRGBO(32, 36, 49, 1),
    surfaceTintColor: Color.fromRGBO(32, 36, 49, 1),
    elevation: 2,
    centerTitle: false,
    titleSpacing: 0,
  ),
  textTheme: TextTheme(
    labelSmall: TextStyle(color: Colors.white),
    labelMedium: TextStyle(color: Colors.white),
    labelLarge: TextStyle(color: Colors.white),
  ),
  cardColor: Color.fromRGBO(32, 36, 49, 1),
);
