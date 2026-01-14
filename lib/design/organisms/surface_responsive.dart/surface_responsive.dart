import 'package:flutter/material.dart';
import 'package:verse_ds/design/atoms/surface/f_blue_surface.dart';
import 'package:verse_ds/design/atoms/surface/f_white_surface.dart';

class SurfacesResponsive extends StatelessWidget {
  
  static const double _breakpoint = 700;

  final Widget leftChild;
  final Widget rightChild;

  const SurfacesResponsive({
    super.key,
    required this.leftChild,
    required this.rightChild,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth >= _breakpoint) {
          
          return SizedBox(
            width: constraints.maxWidth,
            child: Row(
              children: [
                Expanded(
                  child: Center(
                    child: FractionallySizedBox(
                      widthFactor:
                          0.86, 
                      child: FWhiteSurface(child: leftChild),
                    ),
                  ),
                ),
                Expanded(child: FBlueSurface(child: rightChild)),
              ],
            ),
          );
        } else {
          
          return Center(
            child: FWhiteSurface(
              child: leftChild,
            ),
          );
        }
      },
    );
  }
}
