import 'dart:math' as math;
import 'dart:ui';
import 'package:flutter/material.dart';

class RotateGradient extends StatefulWidget {
  
  final Widget child; 
  final double initialAngle; 
  final double width; 
  final double height; 
  final Duration duration; 
  final Curve curve; 
  final RadialGradient gradient; 
  final double blurSigma; 
  final bool showHalfCircle; 
  final bool enableAnimation; 

  const RotateGradient({
    Key? key,
    required this.child,
    this.initialAngle = 0.0,
    required this.width,
    required this.height,
    this.duration = const Duration(seconds: 3),
    this.curve = Curves.linear,
    required this.gradient,
    this.blurSigma = 0.0,
    this.showHalfCircle = true,
    this.enableAnimation = true,
  }) : super(key: key);

  @override
  _RotateGradientState createState() => _RotateGradientState();
}

class _RotateGradientState extends State<RotateGradient> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _rotationAnimation;

  @override
  void initState() {
    super.initState();
    
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    );
    
    _rotationAnimation = Tween<double>(
      begin: 0.0,
      end: 2 * math.pi,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: widget.curve,
    ));

    if (widget.enableAnimation) {
      _controller.repeat();
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: AnimatedBuilder(
        animation: _rotationAnimation,
        builder: (context, child) {
          return ClipPath(
            clipper: widget.showHalfCircle ? _HalfCircleClipper() : null,
            child: Transform.rotate(
              angle: widget.initialAngle + (widget.enableAnimation ? _rotationAnimation.value : 0),
              child: Container(
                width: widget.width,
                height: widget.height,
                decoration: BoxDecoration(
                  gradient: widget.gradient,
                  shape: BoxShape.circle,
                ),
                child: widget.blurSigma > 0
                    ? BackdropFilter(
                        filter: ImageFilter.blur(
                          sigmaX: widget.blurSigma,
                          sigmaY: widget.blurSigma,
                        ),
                        child: widget.child,
                      )
                    : widget.child,
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}


class _HalfCircleClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) / 2;
    
    
    
    path.addArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 4, 
      math.pi, 
    );
  
    
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;


}
