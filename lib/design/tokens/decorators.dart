import 'package:verse_ds/design/tokens/border_radius.dart';
import 'package:verse_ds/design/tokens/borders.dart';
import 'package:verse_ds/design/tokens/component_sizes.dart';
import 'package:verse_ds/design/tokens/palette.dart';
import 'package:verse_ds/design/tokens/spacing.dart';
import 'package:verse_ds/design/tokens/styles.dart';
import 'package:flutter/material.dart';


class Decorators {
  static InputDecoration inputDecoration({
    required bool enabled,
    Widget? suffixIcon,
    Widget? prefixIcon,
    EdgeInsets? contentPadding,
    String? hintText,
    ComponentSize? size,
  }) =>
      InputDecoration(
        contentPadding: contentPadding ?? const EdgeInsets.only(left: spacing2),
        fillColor: enabled ? Palette.grey50 : Palette.grey300,
        filled: true,
        border: _inputBorder(enabled: enabled, error: false, size: size),
        enabledBorder: _inputBorder(enabled: enabled, error: false, size: size),
        disabledBorder:
            _inputBorder(enabled: enabled, error: false, size: size),
        focusedBorder:
            _inputBorder(enabled: enabled, error: false, size: size).copyWith(
          borderSide: const BorderSide(color: Palette.primary, width: 2),
        ),
        errorBorder: _inputBorder(enabled: enabled, error: true, size: size),
        focusedErrorBorder:
            _inputBorder(enabled: enabled, error: true, size: size),
        errorStyle: Styles.text(fontSize: 12, color: Colors.red),
        focusColor: Colors.white,
        hintStyle:
            Styles.text(fontSize: size?.fontSize ?? 16, color: Palette.grey400),
        suffixIcon: suffixIcon,
        prefixIcon: prefixIcon,
        hintText: hintText,
        counterText: '',
      );

  static OutlineInputBorder _inputBorder({
    required bool enabled,
    required bool error,
    ComponentSize? size,
  }) {
    return OutlineInputBorder(
      borderSide: BorderSide(
        color: _inputBorderColor(enabled: enabled, error: error),
        width: error ? 2 : 1,
      ),
      borderRadius: BorderRadius.all(Radius.circular(size?.borderRadius ?? 8)),
    );
  }

  static Color _inputBorderColor({
    required bool enabled,
    required bool error,
  }) {
    if (error) {
      return Palette.red500;
    }

    return enabled ? Palette.grey400 : Palette.grey300;
  }

  static BoxDecoration shimmerDecorator() => BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(8)),
        color: Colors.white,
      );

  static BoxDecoration containerDecorator() => BoxDecoration(
        color: Colors.white,
        borderRadius: CustomBorderRadius.all(),
        border: CustomBorder.all(),
      );
}
