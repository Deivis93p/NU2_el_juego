import 'package:flutter/material.dart';
import '../models/level_data.dart';

class SolutionScreen extends StatelessWidget {
  final String difficultyName;
  final LevelData level;

  const SolutionScreen({
    super.key,
    required this.difficultyName,
    required this.level,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Solución - $difficultyName ${level.levelNumber}'),
        centerTitle: true,
      ),
      body: Center(
        child: Image.asset(
          level.solutionImage,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}
