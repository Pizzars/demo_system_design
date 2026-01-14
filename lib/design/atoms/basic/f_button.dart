import 'package:flutter/material.dart';
import 'package:verse_ds/design/tokens/tokens.dart';

import '../atoms.dart';

class FButton extends StatelessWidget {
  final String text;
  final Function() onPressed;
  final FIcon? leftIcon;
  final FIcon? rightIcon;
  final bool enabled;
  final ComponentSize size;
  final Color color;
  final Color backgroundColor;
  final Color disabledBackgroundColor;
  final Color borderColor;
  final Color disabledBorderColor;
  final Color textColor;

  const FButton.primary({
    super.key,
    required this.text,
    required this.onPressed,
    this.leftIcon,
    this.rightIcon,
    this.enabled = true,
    this.color = PaletteVerse.primary,
    this.size = ComponentSize.large,
  })  : backgroundColor = color,
        disabledBackgroundColor = Palette.grey200,
        borderColor = color,
        disabledBorderColor = Palette.grey200,
        textColor = Palette.whiteAlpha900;

  const FButton.secondary({
    super.key,
    required this.text,
    required this.onPressed,
    this.leftIcon,
    this.rightIcon,
    this.enabled = true,
    this.color = Palette.primary,
    this.size = ComponentSize.large,
  })  : backgroundColor = Colors.transparent,
        disabledBackgroundColor = Colors.transparent,
        borderColor = color,
        disabledBorderColor = Palette.grey300,
        textColor = color;

  const FButton.tertiary({
    super.key,
    required this.text,
    required this.onPressed,
    this.leftIcon,
    this.rightIcon,
    this.enabled = true,
    this.color = Palette.primary,
    this.size = ComponentSize.large,
  })  : backgroundColor = Colors.transparent,
        disabledBackgroundColor = Colors.transparent,
        borderColor = Colors.transparent,
        disabledBorderColor = Colors.transparent,
        textColor = color;

  const FButton.back({
    super.key,
    required this.text,
    required this.onPressed,
    this.enabled = true,
    this.color = Palette.primary,
    this.size = ComponentSize.large,
  })  : backgroundColor = Colors.transparent,
        disabledBackgroundColor = Colors.transparent,
        borderColor = Colors.transparent,
        disabledBorderColor = Colors.transparent,
        textColor = color,
        leftIcon = null,
        rightIcon = null;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: enabled ? onPressed : null,
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor,
        elevation: 0,
        disabledBackgroundColor: disabledBackgroundColor,
        shape: RoundedRectangleBorder(
          side: BorderSide(color: enabled ? borderColor : disabledBorderColor),
          borderRadius: BorderRadius.circular(50),
        ),
      ),
      child: Container(
        padding: EdgeInsets.symmetric(
          vertical: size.paddingVertical,
          horizontal: size.paddingHorizontal,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox.square(
              dimension: size.iconSize,
              child: rightIcon?.copyWith(color: textColor),
            ),
            
            if (backgroundColor == Colors.transparent &&
                borderColor == Colors.transparent &&
                leftIcon == null &&
                rightIcon == null) ...[
              Icon(
                Icons.arrow_back,
                color: enabled ? textColor : Palette.grey300,
                size: size.iconSize,
              ),
              SizedBox(width: 8),
            ],
            FText(
              text,
              textColor: enabled ? textColor : Palette.grey300,
              fontSize: size.fontSize,
            ),
            SizedBox.square(
              dimension: size.iconSize,
              child: leftIcon?.copyWith(color: textColor),
            ),
          ],
        ),
      ),
    );
  }
}
