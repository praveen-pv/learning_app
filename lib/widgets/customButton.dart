import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final Color? backgroundColor;
  final Gradient? gradient;
  final Color? textColor;
  final TextStyle? textStyle;
  final double borderRadius;
  final double padding;
  final double elevation;
  final double width;
  final double height;

  const CustomButton({
    Key? key,
    required this.text,
    required this.onPressed,
    this.backgroundColor,
    this.gradient,
    this.textColor,
    this.textStyle,
    this.borderRadius = 10.0,
    this.padding = 16.0,
    this.elevation = 2.0,
    this.width = double.infinity,
    this.height = 55.0,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;
    return Container(
      width: width,
      height: height,
      padding:   EdgeInsets.symmetric(horizontal: padding),
      margin:   EdgeInsets.symmetric(vertical: screenHeight*.03),
      decoration: BoxDecoration(
        gradient: gradient,
        color: backgroundColor,
        borderRadius: BorderRadius.circular(borderRadius),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            spreadRadius: elevation,
            blurRadius: elevation,
            offset: const Offset(2, 2), // Shadow position
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(borderRadius),
          onTap: onPressed,
          child: Center(
            child: Text(
              text,
              style: textStyle ??
                  TextStyle(
                    color: textColor ?? Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
            ),
          ),
        ),
      ),
    );
  }
}
