import 'package:flutter/material.dart';
import '../data/levels_data.dart';
import '../widgets/word_card.dart';

class LevelScreen extends StatelessWidget {
  final Level level;

  const LevelScreen({super.key, required this.level});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: Color(level.color),
        foregroundColor: Colors.white,
        elevation: 0,
        title: Row(
          children: [
            Icon(level.icon, color: Colors.white, size: 24),
            const SizedBox(width: 8),
            Text(
              level.title,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
            ),
          ],
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(30),
          child: Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Text(
              level.titleSpanish,
              style: TextStyle(
                color: Colors.white.withOpacity(0.85),
                fontSize: 14,
              ),
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          itemCount: level.words.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.0,
          ),
          itemBuilder: (context, index) {
            return WordCard(
              word: level.words[index],
              levelColor: level.color,
            );
          },
        ),
      ),
    );
  }
}