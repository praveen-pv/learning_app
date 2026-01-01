

import 'package:flutter/material.dart';

import 'colors.dart';


class AppPrimaryButton extends StatelessWidget {
  final String buttonText;
  VoidCallback? onpress;
  bool isLoading;
  AppPrimaryButton({super.key, required this.buttonText,  this.onpress,this.isLoading = false});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onpress,
      child: Container(
        alignment: Alignment.center,
        height: 55,
        width: 160,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color:secondotyButtonColor,


        ),


        child:isLoading? CircularProgressIndicator(): Text(buttonText,style: TextStyle(color: Colors.white,fontSize: 18,fontWeight: FontWeight.w400),),
      ),
    );
  }
}
