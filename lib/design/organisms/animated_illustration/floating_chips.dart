import 'dart:math';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:verse_ds/design/organisms/animated_illustration/verse_route_widget.dart';

class FloatingChips extends StatelessWidget {
  final List<FloatingChipData> chips;
  final double maxRadius;

  const FloatingChips({
    super.key,
    required this.chips,
    required this.maxRadius,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (_, constraints) {
        final center =
            Offset(constraints.maxWidth / 2, constraints.maxHeight / 2);
        final chipHeight = responsiveScale(constraints.maxWidth, 32.0,
            minWidth: 320, maxScreen: 900);
        final chipFontSize = responsiveScale(constraints.maxWidth, 12.0,
            minWidth: 320, maxScreen: 900);
        final dotSize = responsiveScale(constraints.maxWidth, 12.0,
            minWidth: 320, maxScreen: 900);
        return Stack(
          children: chips.map((chip) {
            final r = chip.orbitPercent * maxRadius;
            final angle = chip.anglePercent * 2 * pi;

            final dx = center.dx + r * cos(angle);
            final dy = center.dy + r * sin(angle);

            final chipContent = [
              if (!chip.rightAligned)
                Container(
                  width: dotSize,
                  height: dotSize,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.greenAccent,
                    border: Border.all(
                      color: Colors.white,
                      width: 2,
                    ),
                  ),
                ),
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 0, sigmaY: 0),
                  child: Container(
                    margin: chip.rightAligned
                        ? EdgeInsets.only(bottom: 19, left: chipHeight * 2)
                        : EdgeInsets.only(bottom: 19, right: chipHeight * 2),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.25),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: Colors.white.withOpacity(0.3),
                        width: 1.5,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: chipHeight * 0.4,
                          vertical: chipHeight * 0.125),
                      child: Row(
                        children: [
                          if (chip.iconPath.isNotEmpty) ...[
                            SvgPicture.asset(
                              chip.iconPath,
                              width: chipHeight * 0.45,
                              height: chipHeight * 0.45,
                              fit: BoxFit.cover,
                              colorFilter: ColorFilter.mode(
                                Colors.white,
                                BlendMode.srcIn,
                              ),
                            ),
                            SizedBox(width: chipHeight * 0.15),
                          ],
                          Text(
                            chip.text,
                            style: TextStyle(
                              fontSize: chipFontSize,
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              if (chip.rightAligned)
                Container(
                  width: dotSize,
                  height: dotSize,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.greenAccent,
                    border: Border.all(
                      color: Colors.white,
                      width: 2,
                    ),
                  ),
                ),
            ];

            return Positioned(
              top: dy,
              left: dx,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: chipContent,
              ),
            );
          }).toList(),
        );
      },
    );
  }
}
