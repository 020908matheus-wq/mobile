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

    // Reduzido para 300ms para o quique ser mais ágil e responsivo
    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );

    // O Tween faz o ícone partir do tamanho normal (1.0) até um pouco maior (1.25)
    // A curva bounceOut fará ele quicar nessa transição
    animation = Tween<double>(begin: 1.0, end: 1.25).animate(
      CurvedAnimation(parent: controller, curve: Curves.bounceOut),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => controller.forward(), // Ativa o bounce ao tocar
      onTapUp: (_) => controller.reverse(),   // Retorna ao tamanho normal ao soltar
      onTapCancel: () => controller.reverse(), // Prevenção caso o usuário arraste o dedo para fora
      child: ScaleTransition(
        scale: animation,
        child: Icon(widget.icon, size: 30),
      ),
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
}

