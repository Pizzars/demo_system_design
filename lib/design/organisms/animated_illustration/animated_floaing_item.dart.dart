import 'package:flutter/material.dart';
import 'package:verse_ds/design/organisms/animated_illustration/verse_route_widget.dart';

class AnimatedFloatingItem extends StatefulWidget {
  final FloatingItemData data;
  const AnimatedFloatingItem({super.key, required this.data});

  @override
  State<AnimatedFloatingItem> createState() => _AnimatedFloatingItemState();
}

class _AnimatedFloatingItemState extends State<AnimatedFloatingItem>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scale;
  late final Animation<double> _rotation;

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: const Duration(seconds: 4))
          ..repeat(reverse: true);
    _scale = Tween<double>(begin: 0.95, end: 1.05)
        .animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
    _rotation = Tween<double>(begin: 0, end: 0.02)
        .animate(CurvedAnimation(parent: _controller, curve: Curves.linear));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  ImageProvider? get imageProvider {
    if (widget.data.imagePath == null) return null;
    return widget.data.imageType == ImageSourceType.network
        ? NetworkImage(widget.data.imagePath!)
        : AssetImage(widget.data.imagePath!) as ImageProvider;
  }

  double get imageSize => widget.data.imageSize ?? 70.0;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Transform.rotate(
          angle: _rotation.value,
          child: Transform.scale(
            scale: _scale.value,
            child: Column(
              children: [
                if (imageProvider != null)
                  CircleAvatar(
                    backgroundImage: imageProvider,
                    radius: imageSize / 2,
                  )
                else if (widget.data.icon != null)
                  CircleAvatar(
                    backgroundColor: Colors.white,
                    radius: imageSize / 2,
                    child: Icon(widget.data.icon,
                        color: Colors.blue, size: imageSize / 2),
                  ),
                if (widget.data.label.isNotEmpty)
                  Container(
                    margin: const EdgeInsets.only(top: 6),
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white
                          .withValues(alpha: (0.8 * 255).toDouble()),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(widget.data.label,
                        style: const TextStyle(fontSize: 12)),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}
