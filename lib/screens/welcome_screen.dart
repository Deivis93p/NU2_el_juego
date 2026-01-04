import 'dart:math';
import 'package:flutter/material.dart';
import 'package:appjuego/screens/difficulty_screen.dart';



class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  late final Animation<double> _jump;        // salto inicial
  late final Animation<double> _spin;        // giro tipo bailarina (continuo)
  late final Animation<double> _tilt;        // inclinación suave (3D feel)
  late final Animation<double> _splashPop;   // aparición splash
  late final Animation<double> _buttonFade;  // aparece el botón al final

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    );

    // Salto (solo al inicio)
    _jump = Tween<double>(begin: 180, end: 0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
    );

    // Giro tipo bailarina: lo hacemos con una animación suave y luego repetimos
    // Usamos 0..1 para mapear a 0..2pi
    _spin = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    // Inclinación leve para el efecto 3D (aparece con el salto)
    _tilt = Tween<double>(begin: 0.18, end: 0.10).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );

    // Splash aparece después
    _splashPop = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.35, 1.0, curve: Curves.easeOutBack),
      ),
    );

    // Botón aparece al final
    _buttonFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.65, 1.0, curve: Curves.easeIn),
      ),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onStartPressed() {
  Navigator.pushReplacement(
    context,
    MaterialPageRoute(
      builder: (_) => const DifficultyScreen(),
    ),
  );
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, _) {
            final spinAngle = _spin.value * 2 * pi;

            // Matrix con perspectiva para “3D”
            final matrix = Matrix4.identity()
              ..setEntry(3, 2, 0.0018) // perspectiva (más alto = más 3D)
              ..rotateX(_tilt.value)   // leve inclinación
              ..rotateY(spinAngle);    // giro tipo bailarina (eje vertical)

            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 12),

                // Texto arriba
                const Text(
                  'Any Print 3D',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.8,
                  ),
                ),

                const SizedBox(height: 24),

                // Logo metálico: salto (solo se nota al principio) + 3D + giro bailarina
                Transform.translate(
                  offset: Offset(0, (_controller.isAnimating && !_controller.isCompleted)
                      ? _jump.value
                      : 0),
                  child: Transform(
                    alignment: Alignment.center,
                    transform: matrix,
                    child: Image.asset(
                      'assets/images/logo_metal.png',
                      width: 190,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),

                const SizedBox(height: 18),

                // Splash abajo del metálico
                Opacity(
                  opacity: _splashPop.value.clamp(0.0, 1.0),
                  child: Transform.scale(
                    scale: _splashPop.value.clamp(0.0, 1.0),
                    child: Image.asset(
                      'assets/images/logo_splash.png',
                      width: 220,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),

                const Spacer(),

                // Botón Empezar (abajo)
                Opacity(
                  opacity: _buttonFade.value.clamp(0.0, 1.0),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                    child: SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        onPressed: _onStartPressed,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.black,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: const Text(
                          'Empezar',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
