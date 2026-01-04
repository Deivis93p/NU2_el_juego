import 'package:flutter/material.dart';
import 'level_data.dart';

class DifficultyData {
  final String name;
  final List<LevelData> levels;
  final Color color;

  const DifficultyData({
    required this.name,
    required this.levels,
    required this.color,
  });
}
