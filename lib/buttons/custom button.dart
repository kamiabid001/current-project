import 'package:flutter/material.dart';

import '../utiles/app colors.dart';


class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final double height;
  final double width;
  final double fontSize;
  final Color textColor;
  final Color backgroundColor;
  final String? imagePath; 
  final BorderRadius borderRadius; 

  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.height=50,
    this.width = double.infinity,
    this.fontSize = 18,
    this.textColor = Colors.white,
    this.backgroundColor = AppColors.darker,
    this.imagePath,
    this.borderRadius = const BorderRadius.all(Radius.circular(30)), 
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      borderRadius: borderRadius,
      child: Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: borderRadius,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (imagePath != null) ...[
              Image.asset(
                imagePath!,
                height: 24,
                width: 24,
                fit: BoxFit.cover,
              ),
              const SizedBox(width: 8),
            ],
            Text(
              text,
              style: TextStyle(
                color: textColor,
                fontSize: fontSize,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
