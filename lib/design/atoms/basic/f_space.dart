

import 'package:flutter/material.dart';

class CustomSpace extends StatelessWidget {
  const CustomSpace({super.key, required this.size});
  final Size size;

  const CustomSpace.h4({super.key, this.size = const Size(0, 4)});
  const CustomSpace.h8({super.key, this.size = const Size(0, 8)});
  const CustomSpace.h12({super.key, this.size = const Size(0, 12)});
  const CustomSpace.h16({super.key, this.size = const Size(0, 16)});
  const CustomSpace.h24({super.key, this.size = const Size(0, 24)});
  const CustomSpace.h32({super.key, this.size = const Size(0, 32)});

  const CustomSpace.w4({super.key, this.size = const Size(4, 0)});
  const CustomSpace.w8({super.key, this.size = const Size(8, 0)});
  const CustomSpace.w12({super.key, this.size = const Size(12, 0)});
  const CustomSpace.w16({super.key, this.size = const Size(16, 0)});
  const CustomSpace.w24({super.key, this.size = const Size(24, 0)});
  const CustomSpace.w32({super.key, this.size = const Size(32, 0)});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: size.height,
      width: size.width,
    );
  }
}
