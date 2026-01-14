import 'package:flutter/material.dart';
import 'package:verse_ds/design/tokens/component_sizes.dart';
import 'package:verse_ds/design/tokens/palette.dart';


mixin SelectableMixin {
  ComponentSize get size;
  bool get showBorder => false;
  Color? get activeColor => null;
  Color? get inactiveColor => null;
  Color? get borderColor => null;

  
  Color getActiveColor() => activeColor ?? Palette.primary;
  Color getInactiveColor() => inactiveColor ?? Palette.grey300;
  Color getBorderColor() => borderColor ?? Palette.grey400;

  
  EdgeInsets get padding => size.selectionItemPadding;

  
  double get spacing => size.selectionItemSpacing;

  
  Widget buildSelectableContainer({
    required Widget child,
    required bool isActive,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: padding,
        decoration: BoxDecoration(
          border: showBorder
              ? Border.all(
                  color: isActive ? getActiveColor() : getBorderColor(),
                  width: isActive ? 2 : 1,
                )
              : null,
          borderRadius: showBorder ? BorderRadius.circular(size.borderRadius) : null,
          color: showBorder && isActive
              ? getActiveColor().withOpacity(0.1)
              : Colors.transparent,
        ),
        child: child,
      ),
    );
  }
}
