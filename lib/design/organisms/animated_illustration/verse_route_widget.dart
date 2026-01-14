import 'package:flutter/material.dart';
import 'package:verse_ds/design/organisms/animated_illustration/animated_orbital_gradient.dart';
import 'package:verse_ds/design/organisms/animated_illustration/floating_chips.dart';
import 'package:verse_ds/design/organisms/animated_illustration/positioned_clircles.dart';


enum ImageSourceType { asset, network }

class FloatingItemData {
  final double orbitPercent; 
  final double anglePercent; 
  final String label;
  final IconData? icon;
  final String? imagePath;
  final ImageSourceType? imageType;
  final double? imageSize;

  FloatingItemData({
    required this.orbitPercent,
    required this.anglePercent,
    required this.label,
    this.icon,
    this.imagePath,
    this.imageType,
    this.imageSize,
  });
}

class FloatingChipData {
  final String text;
  final String iconPath;
  final double orbitPercent;
  final double anglePercent;
  final bool rightAligned;

  FloatingChipData({
    required this.text,
    required this.iconPath,
    required this.orbitPercent,
    required this.anglePercent,
    this.rightAligned = false,
  });
}



double responsiveScale(double maxWidth, double value,
    {double minWidth = 320, double maxScreen = 650}) {
  if (maxWidth >= maxScreen) return value;
  final scale = (maxWidth - minWidth) / (maxScreen - minWidth);
  return value * scale.clamp(0.5, 1.0);
}

class VerseRouteWidget extends StatelessWidget {
  final String centerKeyword;
  final String centerText;
  final List<FloatingItemData> items;
  final List<FloatingChipData> chips;
  final List<double> circleRadii;
  final Widget? languageSelector;
  final List<Color> backgroundColors;
  final List<Color> topRightColors;
  final List<Color> bottomLeftColors;

  const VerseRouteWidget({
    super.key,
    required this.centerKeyword,
    required this.centerText,
    required this.items,
    required this.chips,
    this.circleRadii = const [120, 180, 260],
    this.languageSelector,
    this.backgroundColors = const [Color(0xFF1FA2FF), Color(0xFF12D8FA)],
    this.topRightColors = const [Color(0xFF9F44D3), Colors.transparent],
    this.bottomLeftColors = const [Color(0xFF12D8FA), Colors.transparent],
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final scaledRadii = circleRadii
            .map((r) => responsiveScale(constraints.maxWidth, r))
            .toList();
        final baseFontSize = 18.0;
        final baseKeywordSize = 24.0;
        final fontSize = responsiveScale(constraints.maxWidth, baseFontSize,
            minWidth: 320, maxScreen: 650);
        final keywordSize = responsiveScale(
            constraints.maxWidth, baseKeywordSize,
            minWidth: 320, maxScreen: 650);
        return Stack(
          children: [
            AnimatedDualOrbitalGradient(
              backgroundColors: backgroundColors,
              topRightColors: topRightColors,
              bottomLeftColors: bottomLeftColors,
            ),
            Positioned.fill(
              child: PositionedCircles(items: items, radii: scaledRadii),
            ),
            FloatingChips(chips: chips, maxRadius: scaledRadii.last),
            if (languageSelector != null)
              Positioned(top: 24, right: 24, child: languageSelector!),
            Center(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 24),
                child: RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    style: TextStyle(fontSize: fontSize, color: Colors.white),
                    children: [
                      TextSpan(
                        text: centerKeyword,
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: keywordSize),
                      ),
                      TextSpan(text: centerText),
                    ],
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
