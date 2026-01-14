import 'package:flutter/material.dart';

class DashboardCardContainer extends StatelessWidget {
  final Widget child;
  final Color shadowColor;

  const DashboardCardContainer(
      {super.key, required this.child, this.shadowColor = Colors.black});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: shadowColor.withOpacity(0.18),
                blurRadius: 24,
                offset: const Offset(0, 8),
                spreadRadius: 2,
              ),
            ],
          ),
          padding: const EdgeInsets.all(16),
          child: child,
        ),
        
        Positioned(
          right: 0,
          bottom: 0,
          width: 80, 
          height: 40, 
          child: IgnorePointer(
            child: Container(
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.only(
                  bottomRight: Radius.circular(12),
                ),
                gradient: RadialGradient(
                  center: Alignment.bottomRight,
                  radius: 1.0,
                  colors: [
                    shadowColor.withOpacity(0.18),
                    Colors.transparent,
                  ],
                  stops: [0.0, 1.0],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
