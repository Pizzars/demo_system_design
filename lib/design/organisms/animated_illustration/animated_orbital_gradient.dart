import 'dart:math';
import 'dart:ui';

import 'package:flutter/material.dart';

class AnimatedDualOrbitalGradient extends StatefulWidget {
  final List<Color> backgroundColors;
  final List<Color> topRightColors;
  final List<Color> bottomLeftColors;

  const AnimatedDualOrbitalGradient({
    super.key,
    this.backgroundColors = const [
      Color(0xFF0059AA),
      Color(0xFF0059AA),
      Color(0xFF01172C),
    ],
    this.topRightColors = const [Color(0xFF9F44D3), Color(0xFF9F44D3)],
    this.bottomLeftColors = const [Color(0xFF4BA9EC), Color(0xFF4BA9EC)],
  });

  @override
  State<AnimatedDualOrbitalGradient> createState() =>
      _AnimatedDualOrbitalGradientState();
}

class _AnimatedDualOrbitalGradientState
    extends State<AnimatedDualOrbitalGradient>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 6),
      vsync: this,
    )..repeat(reverse: true);

    _animation = Tween<double>(begin: 0.0, end: 2 * pi).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Offset _calculateOrbitalOffset(
      Size size, Alignment alignment, double angle, double radius) {
    final baseX = alignment.x > 0 ? size.width : 0;
    final baseY = alignment.y > 0 ? size.height : 0;
    return Offset(
      baseX + radius * cos(angle),
      baseY + radius * sin(angle),
    );
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (_, constraints) {
        final size = constraints.biggest;
        final minSide = size.shortestSide;

        
        final double circleSize = minSide * 0.45; 
        final double movementRadius = minSide * 0.08; 
        final double borderRadius = 16;
        return AnimatedBuilder(
          animation: _animation,
          builder: (context, child) {
            final topRight = _calculateOrbitalOffset(
              size,
              Alignment.topRight,
              _animation.value,
              movementRadius,
            );
            final bottomLeft = _calculateOrbitalOffset(
              size,
              Alignment.bottomLeft,
              -_animation.value,
              movementRadius,
            );

            return ClipRRect(
              borderRadius: BorderRadius.circular(borderRadius),
              child: Stack(
                children: [
                  
                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(borderRadius),
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: widget.backgroundColors,
                          )),
                    ),
                  ),

                  
                  Positioned(
                    left: topRight.dx - circleSize / 2,
                    top: topRight.dy - circleSize / 4,
                    child: _GlassCircle(
                      size: circleSize,
                      colors: widget.topRightColors,
                    ),
                  ),

                  
                  Positioned(
                    left: bottomLeft.dx - circleSize / 7,
                    top: bottomLeft.dy - circleSize / 2,
                    child: _GlassCircle(
                      size: circleSize,
                      colors: widget.bottomLeftColors,
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}

class _GlassCircle extends StatelessWidget {
  final double size;
  final List<Color> colors;

  const _GlassCircle({
    required this.size,
    required this.colors,
  });

  @override
  Widget build(BuildContext context) {
    
    return Transform.translate(
      offset: Offset(-size * 0.2, -size * 0.2),
      child: CustomPaint(
        size: Size(size * 1.4, size * 1.4), 
        painter: _IrregularGlassCirclePainter(colors: colors),
        child: SizedBox(
          width: size * 1.4,
          height: size * 1.4,
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 0, sigmaY: 0),
            child: Container(),
          ),
        ),
      ),
    );
  }
}

class _IrregularGlassCirclePainter extends CustomPainter {
  final List<Color> colors;

  _IrregularGlassCirclePainter({required this.colors});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..shader = RadialGradient(
        colors: colors,
        radius: 1.5,
        center: Alignment.center,
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 16);

    final path = Path();

    
    path.moveTo(size.width * 0.5, 0);
    path.cubicTo(
      size.width * 0.95,
      size.height * 0.1,
      size.width * 1.05,
      size.height * 0.7,
      size.width * 0.65,
      size.height * 1.05,
    );
    path.cubicTo(
      size.width * 0.3,
      size.height * 1.15,
      size.width * -0.05,
      size.height * 0.7,
      size.width * 0.1,
      size.height * 0.3,
    );
    path.cubicTo(
      size.width * 0.15,
      size.height * 0.05,
      size.width * 0.4,
      size.height * 0.0,
      size.width * 0.5,
      0,
    );
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
