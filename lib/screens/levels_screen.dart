import 'package:flutter/material.dart';
import '../models/difficulty_data.dart';
import 'level_detail_screen.dart';

class LevelsScreen extends StatelessWidget {
  final DifficultyData difficulty;

  const LevelsScreen({super.key, required this.difficulty});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(difficulty.name),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          itemCount: difficulty.levels.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
          ),
          itemBuilder: (context, index) {
            final level = difficulty.levels[index];

            return ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: difficulty.color,
                foregroundColor: Colors.black,
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => LevelDetailScreen(
                      difficulty: difficulty,
                      levelIndex: index,
                    ),
                  ),
                );
              },
              child: Text(
                level.levelNumber.toString(),
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
              ),
            );
          },
        ),
      ),
    );
  }
}
