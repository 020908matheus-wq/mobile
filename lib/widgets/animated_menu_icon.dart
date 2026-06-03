import 'package:flutter/material.dart';

class AnimatedMenuIcon extends StatefulWidget {
  final IconData icon;
  const AnimatedMenuIcon({super.key, required this.icon});

  @override
  State<AnimatedMenuIcon> createState() => _AnimatedMenuIconState();
}

class _AnimatedMenuIconState extends State<AnimatedMenuIcon>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;
  late Animation<double> animation;

  @override
  void initState() {
    super.initState();
    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    animation = Tween<double>(begin: 1.0, end: 1.25).animate(
      CurvedAnimation(parent: controller, curve: Curves.bounceOut),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => controller.forward(),
      onTapUp: (_) => controller.reverse(),
      onTapCancel: () => controller.reverse(),
      child: ScaleTransition(
        scale: animation,
        child: Icon(widget.icon, size: 30, color: const Color(0xFF2D3748)),
      ),
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
}
