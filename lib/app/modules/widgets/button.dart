import 'package:flutter/material.dart';
import 'app_text.dart'; // pastikan ada AppText jika mau pakai

class CustomElevatedButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final double height;
  final Color backgroundColor;
  final Color textColor;
  final double borderRadius;

  const CustomElevatedButton({
    Key? key,
    required this.text,
    required this.onPressed,
    this.height = 48,
    this.backgroundColor = const Color(0xFFCECECE),
    this.textColor = Colors.black,
    this.borderRadius = 8,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius),
          ),
        ),
        child: AppText(
          text,
          color: textColor,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
