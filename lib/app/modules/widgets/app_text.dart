import 'package:flutter/material.dart';

enum TextCase { normal, uppercase, lowercase }

class AppText extends StatelessWidget {
  final String text;
  final double fontSize;
  final FontWeight fontWeight;
  final Color color;
  final TextAlign textAlign;
  final int? maxLines;
  final TextCase textCase;
  final TextOverflow overflow;

  const AppText(this.text,
      {super.key,
      this.fontSize = 14,
      this.fontWeight = FontWeight.normal,
      this.color = Colors.black,
      this.textAlign = TextAlign.start,
      this.maxLines,
      this.textCase = TextCase.normal,
      this.overflow = TextOverflow.ellipsis});

  @override
  Widget build(BuildContext context) {
    String displayText = text;
    switch (textCase) {
      case TextCase.uppercase:
        displayText = text.toUpperCase();
        break;
      case TextCase.lowercase:
        displayText = text.toLowerCase();
        break;
      case TextCase.normal:
        displayText = text;
        break;
    }

    return Text(
      displayText,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: maxLines != null ? TextOverflow.ellipsis : null,
      style: TextStyle(
        fontFamily: 'Pretendard',
        fontSize: fontSize,
        fontWeight: fontWeight,
        color: color,
      ),
    );
  }
}
