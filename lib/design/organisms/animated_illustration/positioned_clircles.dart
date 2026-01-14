import 'dart:math';

import 'package:flutter/material.dart';
import 'package:verse_ds/design/organisms/animated_illustration/animated_floaing_item.dart.dart';
import 'package:verse_ds/design/organisms/animated_illustration/verse_route_widget.dart';

class CirclePainter extends CustomPainter {
  final List<double> radii;
  CirclePainter(this.radii);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.2)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    final center = Offset(size.width / 2, size.height / 2);
    for (double radius in radii) {
      canvas.drawCircle(center, radius, paint);
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}

class PositionedCircles extends StatelessWidget {
  final List<FloatingItemData> items;
  final List<double> radii;

  const PositionedCircles(
      {super.key, required this.items, required this.radii});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (_, constraints) {
        final center =
            Offset(constraints.maxWidth / 2, constraints.maxHeight / 2);
        final itemSize =
            responsiveScale(constraints.maxWidth, 70.0); 
        return CustomPaint(
          painter: CirclePainter(radii),
          child: Stack(
            children: items.map((item) {
              final r = item.orbitPercent * radii.last;
              final angle = item.anglePercent * 2 * pi;

              final dx = center.dx + r * cos(angle);
              final dy = center.dy + r * sin(angle);

              return Positioned(
                left: dx - itemSize / 2,
                top: dy - itemSize / 2,
                child: AnimatedFloatingItem(
                  data: item,
                ),
              );
            }).toList(),
          ),
        );
      },
    );
  }
}
