import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../core/common/colors.dart';




class CustomTextField extends StatelessWidget {
  final double? width;
  final double? height;
  final TextEditingController controller;
  final String label;
  final TextStyle? labelStyle;
  final String hintText;
  final TextStyle? hintStyle;
  final EdgeInsetsGeometry? padding;
  final Color? backgroundColor;
  final bool? borderColor;
  final double borderRadius;
  final TextInputType? keyboardType;
  final bool obscureText;
  final int? maxLines;
  final int? minLines;
  final TextStyle? textStyle;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final InputBorder? border;
  final InputBorder? focusedBorder;
  final InputBorder? enabledBorder;
  final EdgeInsetsGeometry? margin;
  final TextAlign textAlign;
  final bool readOnly; // Added readOnly property
  final bool isError; // added for border red color error happened
  final bool isRequired;
  final List<TextInputFormatter>? inputFormatters;

  const CustomTextField({
    Key? key,
    this.width,
    this.height,
    required this.controller,
    required this.label,
    this.labelStyle,
    required this.hintText,
    this.hintStyle,
    this.padding,
    this.backgroundColor = Colors.white,
    this.borderColor,
    this.borderRadius = 10.0,
    this.keyboardType,
    this.obscureText = false,
    this.maxLines,
    this.minLines,
    this.textStyle,
    this.prefixIcon,
    this.suffixIcon,
    this.border,
    this.focusedBorder,
    this.enabledBorder,
    this.margin,
    this.textAlign = TextAlign.start,
    this.readOnly = false,// Initialize readOnly
    this.isError = false,
    this.isRequired = false,
    this.inputFormatters,

  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;
    return Container(
      margin: margin,
      width: width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: labelStyle,
          ),
          SizedBox(height: screenHeight*0.01),
          Container(
            height: height,
            padding: padding ?? const EdgeInsets.symmetric(horizontal: 16.0),
            decoration: BoxDecoration(
              color: backgroundColor,
              borderRadius: BorderRadius.circular(borderRadius),
              // border: borderColor != false ? Border.all(color: CustomColors.textFieldBorderColor) : null,
              border: Border.all(
                color: isError ? Colors.red : CustomColors.textFieldBorderColor,
              ),

            ),
            child: TextField(
              controller: controller,
              keyboardType: keyboardType,
              obscureText: obscureText,
              maxLines: maxLines ?? 1,
              minLines: minLines,
              style: textStyle,
              textAlign: textAlign,
              readOnly: readOnly, // Apply readOnly
              inputFormatters: inputFormatters,
              decoration: InputDecoration(
                hintText: hintText,
                hintStyle: hintStyle,
                border: border ?? InputBorder.none,
                focusedBorder: focusedBorder ?? InputBorder.none,
                enabledBorder: enabledBorder ?? InputBorder.none,
                prefixIcon: prefixIcon,
                suffixIcon: suffixIcon,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
