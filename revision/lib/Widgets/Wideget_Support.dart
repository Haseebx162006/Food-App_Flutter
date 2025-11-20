import 'package:flutter/material.dart';

class AppWidget {
  static TextStyle regular({
    double fontSize = 16,
    Color color = Colors.black,
  }) {
    return TextStyle(
      fontFamily: "Poppins",
      fontWeight: FontWeight.w400,
      fontSize: fontSize,
      color: color,
    );
  }

  static TextStyle semiBold({
    double fontSize = 18,
    Color color = Colors.black,
  }) {
    return TextStyle(
      fontFamily: "Poppins",
      fontWeight: FontWeight.w600,
      fontSize: fontSize,
      color: color,
    );
  }

  static TextStyle bold({
    double fontSize = 20,
    Color color = Colors.black,
  }) {
    return TextStyle(
      fontFamily: "Poppins",
      fontWeight: FontWeight.w700,
      fontSize: fontSize,
      color: color,
    );
  }
  
  static TextStyle header({
    double fontSize = 24,
    Color color = Colors.black,
  }) {
    return TextStyle(
      fontFamily: "Poppins",
      fontWeight: FontWeight.w700,
      fontSize: fontSize,
      color: color,
    );
  }

  // ----------------------------
  // Light Text
  // ----------------------------
  static TextStyle light({
    double fontSize = 15,
    Color color = Colors.black38,
  }) {
    return TextStyle(
      fontFamily: "Poppins",
      fontWeight: FontWeight.w500,
      fontSize: fontSize,
      color: color,
    );
  }
}
