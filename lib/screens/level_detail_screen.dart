import 'package:flutter/material.dart';
import '../models/difficulty_data.dart';
import 'solution_screen.dart';

class LevelDetailScreen extends StatefulWidget {
  final DifficultyData difficulty;
  final int levelIndex;

  const LevelDetailScreen({
    super.key,
    required this.difficulty,
    required this.levelIndex,
  });

  @override
  State<LevelDetailScreen> createState() => _LevelDetailScreenState();
}

class _LevelDetailScreenState extends State<LevelDetailScreen> {
  late int currentIndex;

  @override
  void initState() {
    super.initState();
    currentIndex = widget.levelIndex;
  }

  @override
  Widget build(BuildContext context) {
    final level = widget.difficulty.levels[currentIndex];
    final isFirst = currentIndex == 0;
    final isLast = currentIndex == widget.difficulty.levels.length - 1;

    return Scaffold(
      appBar: AppBar(
        title: Text('${widget.difficulty.name} - Nivel ${level.levelNumber}'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(
              child: Center(
                child: AspectRatio(
                  aspectRatio: 3 / 4,
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.asset(
                            level.setupImage,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),

                      // Botón dentro de la imagen
                      Positioned(
  top: 12,
  right: 12,
  child: InkWell(
    borderRadius: BorderRadius.circular(30),
    onTap: () async {
      final ok = await _confirmSolution(context);
      if (ok != true) return;

      if (!context.mounted) return;
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => SolutionScreen(
            difficultyName: widget.difficulty.name,
            level: level,
          ),
        ),
      );
    },
    child: Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.65),
        shape: BoxShape.circle,
      ),
      child: const Icon(
        Icons.visibility, // o Icons.lightbulb_outline
        color: Colors.white,
        size: 24,
      ),
    ),
  ),
),

                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 14),

            // Controles de navegación de nivel
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: isFirst
                        ? null
                        : () => setState(() => currentIndex--),
                    child: const Text('Anterior'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: widget.difficulty.color,
                      foregroundColor: Colors.black,
                    ),
                    onPressed: isLast
                        ? null
                        : () => setState(() => currentIndex++),
                    child: const Text(
                      'Siguiente',
                      style: TextStyle(fontWeight: FontWeight.w800),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 8),

            Text(
              'Nivel ${level.levelNumber} de ${widget.difficulty.levels.length}',
              style: TextStyle(color: Colors.white.withOpacity(0.75)),
            ),
          ],
        ),
      ),
    );
  }

  Future<bool?> _confirmSolution(BuildContext context) {
    return showDialog<bool>(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: const Text('Ver solución'),
          content: const Text('¿Seguro que querés ver la solución de este nivel?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancelar'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Ver'),
            ),
          ],
        );
      },
    );
  }
}
