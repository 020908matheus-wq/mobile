import 'package:flutter/material.dart';

class StartButton extends StatefulWidget {
  const StartButton({super.key});

  @override
  State<StartButton> createState() => _StartButtonState();
}

class _StartButtonState extends State<StartButton> {
  double scale = 1.0;
  bool isMeditating = false;

  void _handleTap() {
    setState(() {
      isMeditating = !isMeditating;
    });

    // Mostra um aviso interativo na tela informando o status
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          isMeditating 
              ? "🧘 Sessão Iniciada! Foque na sua respiração..." 
              : "Sessão pausada.",
        ),
        duration: const Duration(seconds: 2),
        backgroundColor: isMeditating ? Colors.teal : Colors.blueGrey,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => scale = 1.08),
      onTapCancel: () => setState(() => scale = 1.0),
      onTapUp: (_) {
        setState(() => scale = 1.0);
        _handleTap();
      },
      child: AnimatedScale(
        scale: scale,
        duration: const Duration(milliseconds: 150),
        curve: Curves.easeOut,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 18),
          decoration: BoxDecoration(
            color: isMeditating ? Colors.redAccent : Colors.teal,
            borderRadius: BorderRadius.circular(30),
            boxShadow: [
              BoxShadow(
                color: (isMeditating ? Colors.redAccent : Colors.teal).withOpacity(0.3),
                blurRadius: 10,
                offset: const Offset(0, 5),
              )
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (isMeditating) ...[
                const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 2,
                  ),
                ),
                const SizedBox(width: 12),
              ],
              Text(
                isMeditating ? "Parar Meditação" : "Iniciar Meditação",
                style: const TextStyle(
                  color: Colors.white, 
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
