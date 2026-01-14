import 'package:flutter/material.dart';
import 'package:verse_ds/design/tokens/styles.dart';

class FText extends StatelessWidget {
  const FText(
    this.text, {
    super.key,
    this.textColor,
    this.fontWeight,
    this.textDecoration,
    this.maxLines,
    this.textAlign,
    this.fontSize = 14,
    this.overflow,
    this.height = 1,
  });

  final String? text;
  final Color? textColor;
  final FontWeight? fontWeight;
  final TextDecoration? textDecoration;
  final double? fontSize;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;
  final double? height;

  @override
  Widget build(BuildContext context) {
    return Text(
      text ?? '',
      textAlign: textAlign,
      maxLines: maxLines ?? 100,
      overflow: overflow,

      
      style: Styles.text(
        fontWeight: fontWeight,
        fontSize: fontSize,
        color: textColor,
        decoration: textDecoration,
        height: height,
      ),
    );
  }
}

enum TextType { h1, h2, h3, p1, p2, custom }
