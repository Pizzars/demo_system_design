import 'package:flutter/material.dart';
import 'package:verse_ds/design/tokens/palette.dart';


class FWhiteSurface extends StatelessWidget {
  final Widget child;

  const FWhiteSurface({Key? key, required this.child}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: PaletteVerse.background,
      child: Center(
        child: child,
      ),
    );
  }
}