import 'package:flutter/material.dart';



extension DimensExtension on BuildContext {
  Size get size => MediaQuery.sizeOf(this);

  
  
  
  
  
  double width([double? value]) {
    if (value != null) {
      return size.width * value;
    }
    return size.width;
  }

  
  
  
  
  
  double height([double? value]) {
    if (value != null) {
      return size.height * value;
    }
    return size.height;
  }

  
  
  
  
  
  
  
  EdgeInsets fromLTRB(double left, double top, double right, double bottom) {
    return EdgeInsets.fromLTRB(
      left > 1 ? left : width() * left,
      top > 1 ? top : width() * top,
      right > 1 ? right : width() * right,
      bottom > 1 ? bottom : width() * bottom,
    );
  }

  
  
  
  
  
  
  
  EdgeInsets symetric(double horizontal, double vertical) {
    return EdgeInsets.symmetric(
      vertical: vertical > 1 ? vertical : width() * vertical,
      horizontal: horizontal > 1 ? horizontal : width() * horizontal,
    );
  }

  
  
  
  
  
  
  
  EdgeInsets all(double value) =>
      EdgeInsets.all(value > 1 ? value : width() * value);

  
  
  
  
  
  
  
  EdgeInsets horizontal(double value) =>
      EdgeInsets.symmetric(horizontal: value > 1 ? value : width() * value);

  
  
  
  
  
  
  
  EdgeInsets vertical(double value) =>
      EdgeInsets.symmetric(vertical: value > 1 ? value : width() * value);

  
  
  
  
  
  
  
  EdgeInsets top(double value) =>
      EdgeInsets.only(top: value > 1 ? value : width() * value);

  
  
  
  
  
  
  
  EdgeInsets left(double value) =>
      EdgeInsets.only(left: value > 1 ? value : width() * value);

  
  
  
  
  
  
  
  EdgeInsets right(double value) =>
      EdgeInsets.only(right: value > 1 ? value : width() * value);

  
  
  
  
  
  
  
  EdgeInsets bottom(double value) =>
      EdgeInsets.only(bottom: value > 1 ? value : width() * value);
}
