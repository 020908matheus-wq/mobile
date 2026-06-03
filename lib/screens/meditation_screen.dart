import 'package:flutter/material.dart';

// TELA DE MEDITAÇÃO
class MeditationScreen extends StatelessWidget {
  const MeditationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F8),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Color(0xFF2D3748)),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Sessão de Relaxamento",
          style: TextStyle(
            color: Color(0xFF2D3748),
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(24),
                  child: Image.network(
                    'https://unsplash.com',
                    width: 280,
                    height: 220,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      width: 280,
                      height: 220,
                      color: Colors.teal.withOpacity(0.1),
                      child: const Icon(Icons.spa, size: 80, color: Colors.teal),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 40),
              
              // Texto com animação de Fade-In
              const FadeIntroText(
                text: "Encontre uma posição confortável, feche os olhos e foque apenas na sua respiração.",
              ),
              const SizedBox(height: 16),
              
              Text(
                "Duração recomendada: 10 minutos",
                style: TextStyle(
                  fontSize: 14,
                  color: const Color(0xFF2D3748).withOpacity(0.6),
                  fontStyle: FontStyle.italic,
                ),
              ),
              const SizedBox(height: 56),
              
              // Botão com animação de Escala
              const Center(
                child: StartButton(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// COMPONENTE TEXTO COM FADE-IN (Rubrica 3 - Fade-In)
class FadeIntroText extends StatefulWidget {
  final String text;
  const FadeIntroText({super.key, required this.text});

  @override
  State<FadeIntroText> createState() => _FadeIntroTextState();
}

class _FadeIntroTextState extends State<FadeIntroText> {
  double opacity = 0.0;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 300), () {
      if (mounted) {
        setState(() => opacity = 1.0);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      opacity: opacity,
      duration: const Duration(seconds: 1),
      curve: Curves.easeIn,
      child: Text(
        widget.text,
        textAlign: TextAlign.center,
        style: const TextStyle(fontSize: 18),
      ),
    );
  }
}

// COMPONENTE BOTÃO COM ESCALA (Rubrica 2 - Scale)
class StartButton extends StatefulWidget {
  const StartButton({super.key});

  @override
  State<StartButton> createState() => _StartButtonState();
}

class _StartButtonState extends State<StartButton> {
  double scale = 1.0;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => scale = 1.1),
      onTapUp: (_) => setState(() => scale = 1.0),
      onTapCancel: () => setState(() => scale = 1.0),
      child: AnimatedScale(
        scale: scale,
        duration: const Duration(milliseconds: 150),
        curve: Curves.easeOut,
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Colors.green,
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Text(
            "Iniciar Meditação",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}
