import 'package:flutter/material.dart';
import '../data/game_data.dart';
import 'levels_screen.dart';

class DifficultyScreen extends StatelessWidget {
  const DifficultyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Seleccionar dificultad'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView.separated(
          itemCount: difficulties.length,
          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final difficulty = difficulties[index];

            return SizedBox(
  height: 56,
  child: ElevatedButton(
    style: ElevatedButton.styleFrom(
      backgroundColor: difficulty.color,
      foregroundColor: Colors.black, // para amarillo/verde se lee mejor
    ),
    onPressed: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => LevelsScreen(difficulty: difficulty),
        ),
      );
    },
    child: Text(
      difficulty.name,
      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
    ),
  ),
);

          },
        ),
      ),
    );
  }
}
