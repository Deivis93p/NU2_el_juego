import 'package:flutter/material.dart';
import '../models/difficulty_data.dart';
import '../models/level_data.dart';

List<LevelData> buildLevels(String key) {
  return List.generate(24, (i) {
    final levelNumber = i + 1;
    return LevelData(
      levelNumber: levelNumber,
      setupImage: 'assets/images/${key}_${levelNumber}_setup.png',
      solutionImage: 'assets/images/${key}_${levelNumber}_solution.png',
    );
  });
}

final List<DifficultyData> difficulties = [
  DifficultyData(
    name: 'Muy fácil',
    levels: buildLevels('muy_facil'),
    color: const Color(0xFF7CFC00), // verde manzana (LawnGreen)
  ),
  DifficultyData(
    name: 'Fácil',
    levels: buildLevels('facil'),
    color: const Color(0xFFFFD600), // amarillo fuerte
  ),
  DifficultyData(
    name: 'Medio',
    levels: buildLevels('medio'),
    color: const Color(0xFFFF3B30), // rojo
  ),
  DifficultyData(
    name: 'Difícil',
    levels: buildLevels('dificil'),
    color: const Color(0xFF9C27B0), // violeta
  ),
  DifficultyData(
    name: 'Muy difícil',
    levels: buildLevels('muy_dificil'),
    color: const Color(0xFF2196F3), // azul
  ),
];
