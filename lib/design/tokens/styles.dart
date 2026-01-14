import 'package:flutter/material.dart';
import 'package:verse_ds/design/tokens/palette.dart';

export 'package:verse_ds/design/tokens/palette.dart';

class Styles {
  static TextStyle text({
    FontWeight? fontWeight,
    double? fontSize = 14,
    Color? color,
    TextDecoration? decoration,
    double? height,
  }) {
    return TextStyle(
      fontFamily: 'Roboto', 
      fontWeight: fontWeight ?? FontWeight.w400,
      fontSize: fontSize!,
      color: color ?? Colors.black,
      decoration: decoration ?? TextDecoration.none,
      letterSpacing: .07,
      height: height,
    );
  }
}

@immutable
class AppStyle {
  AppStyle({Size? screenSize}) {
    if (screenSize == null) {
      scale = 1;
      return;
    }
    final shortestSide = screenSize.shortestSide;
    const tabletXl = 1000;
    const tabletLg = 800;
    const tabletSm = 600;
    const phoneLg = 400;
    if (shortestSide > tabletXl) {
      scale = 1.25;
    } else if (shortestSide > tabletLg) {
      scale = 1.15;
    } else if (shortestSide > tabletSm) {
      scale = 1;
    } else if (shortestSide > phoneLg) {
      scale = .9; 
    } else {
      scale = .85; 
    }
    
  }

  late final double scale;

  
  final Palette colors = Palette();

  
  late final _Corners corners = _Corners();

  late final _Shadows shadows = _Shadows();

  
  late final _Insets insets = _Insets(scale);

  
  late final _Text text = _Text(scale);

  
  final _Times times = _Times();

  
  late final _Sizes sizes = _Sizes();
}

@immutable
class _Text {
  _Text(this._scale);
  final double _scale;

  late final TextStyle displayLarge = _createFont(
    sizePx: 32,
    heightPx: 40,
    weight: FontWeight.w700,
  );

  late final TextStyle displayMedium = _createFont(
    sizePx: 28,
    heightPx: 36,
    weight: FontWeight.w700,
  );

  late final TextStyle displaySmall = _createFont(
    sizePx: 24,
    heightPx: 32,
    weight: FontWeight.w700,
  );

  late final TextStyle headlineLarge = _createFont(
    sizePx: 22,
    heightPx: 28,
    weight: FontWeight.w700,
  );

  late final TextStyle headlineMedium = _createFont(
    sizePx: 20,
    heightPx: 28,
    weight: FontWeight.w600,
  );

  late final TextStyle headlineSmall = _createFont(
    sizePx: 18,
    heightPx: 26,
    weight: FontWeight.w500,
  );

  late final TextStyle titleLarge = _createFont(
    sizePx: 16,
    heightPx: 24,
    weight: FontWeight.w600,
  );

  late final TextStyle bodyLarge = _createFont(
    sizePx: 16,
    heightPx: 24,
    weight: FontWeight.w500,
  );

  late final TextStyle bodyMedium = _createFont(
    sizePx: 14,
    heightPx: 20,
    weight: FontWeight.w400,
  );

  late final TextStyle bodySmall = _createFont(
    sizePx: 12,
    heightPx: 16,
    weight: FontWeight.w400,
  );

  late final TextStyle labelLarge = _createFont(
    sizePx: 12,
    heightPx: 16,
    weight: FontWeight.w600,
  );

  late final TextStyle labelMedium = _createFont(
    sizePx: 10,
    heightPx: 14,
    weight: FontWeight.w600,
  );

  late final TextStyle labelSmall = _createFont(
    sizePx: 8,
    heightPx: 12,
    weight: FontWeight.w600,
  );

  late final TextStyle buttonLarge = _createFont(
    sizePx: 16,
    heightPx: 24,
    weight: FontWeight.w600,
  );

  late final TextStyle buttonMedium = _createFont(
    sizePx: 14,
    heightPx: 20,
    weight: FontWeight.w600,
  );

  late final TextStyle buttonSmall = _createFont(
    sizePx: 12,
    heightPx: 16,
    weight: FontWeight.w600,
  );

  TextStyle _createFont({
    required double sizePx,
    double? heightPx,
    double? spacingPc,
    FontWeight? weight,
  }) {
    sizePx *= _scale;
    if (heightPx != null) {
      heightPx *= _scale;
    }
    return TextStyle(
      fontFamily: 'Roboto', 
      fontSize: sizePx,
      height: heightPx != null ? (heightPx / sizePx) : null,
      letterSpacing:
          spacingPc != null ? sizePx * spacingPc * 0.01 : null,
      fontWeight: weight,
    );
  }
}

@immutable
class _Times {
  final Duration fast = const Duration(milliseconds: 300);
  final Duration med = const Duration(milliseconds: 600);
  final Duration slow = const Duration(milliseconds: 900);
  final Duration pageTransition = const Duration(milliseconds: 200);
}

@immutable
class _Corners {
  late final double sm = 4;
  late final double md = 8;
  late final double lg = 32;
}


class _Sizes {
  double get maxContentWidth1 => 800;
  double get maxContentWidth2 => 600;
  double get maxContentWidth3 => 500;
  final Size minAppSize = const Size(380, 250);
}

@immutable
class _Insets {
  _Insets(this._scale);
  final double _scale;

  late final double xxs = 4 * _scale;
  late final double xs = 8 * _scale;
  late final double sm = 16 * _scale;
  late final double md = 24 * _scale;
  late final double lg = 32 * _scale;
  late final double xl = 48 * _scale;
  late final double xxl = 56 * _scale;
  late final double offset = 80 * _scale;
}

@immutable
class _Shadows {
  final textSoft = [
    Shadow(
        color: Colors.black.withOpacity(.25),
        offset: const Offset(0, 2),
        blurRadius: 4),
  ];
  final text = [
    Shadow(
        color: Colors.black.withOpacity(.6),
        offset: const Offset(0, 2),
        blurRadius: 2),
  ];
  final textStrong = [
    Shadow(
        color: Colors.black.withOpacity(.6),
        offset: const Offset(0, 4),
        blurRadius: 6),
  ];
}
