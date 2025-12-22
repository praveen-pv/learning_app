import 'package:flutter/material.dart';


class CustomColors {
  static const Color transparentColor = Colors.transparent;
  static const Color grayText = Color(0xFF44575B);
  static const Color primaryColor = Color(0xFFA41E22);
  //static const Color secondaryColor = Color(0xFFEF979A);
  static const Color secondaryColor = Color(0xFFF1A3A6);
  static const Color white = Color(0xFFffffff);
  static const Color containerGrayBgColor = Color(0xFFF1F1F1);

  static const Color textFieldBorderColor = Color(0xFFB2B2B2);
  static const Color buttonBlueColor = Color(0xFF3F64E7);
  static const Color secondaryButtonBlueColor = Color(0xFFF2FAFF);

  // --------------------------------------------------------------------------------

  static const Color color1 = Color(0xFFFEF9E4); // Light Red
  static const Color color2 = Color(0xFFDFEDC9); // Light Green
  static const Color color3 = Color(0xFF727357); // Light Blue
  static const Color color4 = Color(0xFF807DAA); // Light Yellow
  static const Color color5 = Color(0xFF4B6C78); // Light Purple
  static const Color color6 = Color(0xFFC4DAFB); // Light Lime
  static const Color color7 = Color(0xFFC7F6D3); // Light Orange

  // --------------------------------------------------------------------------------

  static const Color borderOrange = Color(0xFFED974F); // Light Orange
  static const Color borderBlue = Color(0xFF2A4DD0); // Light Orange

  static LinearGradient lightBlueGradientNational() {
    return const LinearGradient(
      colors: [
        Color(0xFF75DBFB), // Top color
        Color(0xFF0063BF), // Bottom color
      ],
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
    );
  }

  static LinearGradient lightBlueGradient() {
    return LinearGradient(
      colors: [
        Color(0xFF75DBFB), // Top color
        Color(0xFF0063BF), // Bottom color
      ],
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
    );
  }
}
