import 'package:flutter/material.dart';
import 'package:verse_ds/design/tokens/tokens.dart';

class FDivider extends StatelessWidget {
  const FDivider({super.key, this.color});

  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Divider(height: 1, color: color ?? Palette.grey500);
  }
}
