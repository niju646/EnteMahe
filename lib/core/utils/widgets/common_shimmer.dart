import 'package:flutter/material.dart';

class CommonShimmer extends StatefulWidget {
  final double? width;
  final double? height;
  final double radius;
  final bool isCircle;

  const CommonShimmer({
    super.key,
    this.width,
    this.height,
    this.radius = 10,
    this.isCircle = false,
  });

  @override
  State<CommonShimmer> createState() => _CommonShimmerState();
}

class _CommonShimmerState extends State<CommonShimmer>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);
    _anim = CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _anim,
      builder: (_, _) => Container(
        width: widget.width,
        height: widget.height,
        decoration: BoxDecoration(
          color: Color.lerp(
            const Color(0xFFEDE9E3),
            const Color(0xFFF8F5F0),
            _anim.value,
          ),
          borderRadius: widget.isCircle
              ? null
              : BorderRadius.circular(widget.radius),
          shape: widget.isCircle ? BoxShape.circle : BoxShape.rectangle,
        ),
      ),
    );
  }
}
