import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/levels_data.dart';
import 'level_quiz_screen.dart';

class QuizSelectionScreen extends StatefulWidget {
  const QuizSelectionScreen({super.key});

  @override
  State<QuizSelectionScreen> createState() => _QuizSelectionScreenState();
}

class _QuizSelectionScreenState extends State<QuizSelectionScreen> {
  Map<int, int> _stars = {};

  @override
  void initState() {
    super.initState();
    _loadStars();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _loadStars();
  }

  void _loadStars() async {
    final prefs = await SharedPreferences.getInstance();
    final Map<int, int> stars = {};
    for (int i = 0; i < levels.length; i++) {
      stars[i] = prefs.getInt('stars_level_$i') ?? 0;
    }
    setState(() => _stars = stars);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF3E0),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFFE65100), Color(0xFFFF8F00)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: Column(
                children: [
                  const Icon(Icons.quiz_rounded, color: Colors.white, size: 44),
                  const SizedBox(height: 8),
                  const Text(
                    'Quiz por Nivel',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '¡Elige un nivel y demuestra lo que sabes!',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.9),
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(vertical: 16),
                itemCount: levels.length,
                itemBuilder: (context, index) {
                  final level = levels[index];
                  final stars = _stars[index] ?? 0;
                  return GestureDetector(
                    onTap: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => LevelQuizScreen(
                            level: level,
                            levelIndex: index,
                          ),
                        ),
                      );
                      _loadStars();
                    },
                    child: Container(
                      margin: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 6),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Color(level.color).withOpacity(0.2),
                            blurRadius: 8,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 54,
                            height: 54,
                            decoration: BoxDecoration(
                              color: Color(level.color),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Icon(level.icon,
                                color: Colors.white, size: 28),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  level.title,
                                  style: const TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF212121),
                                  ),
                                ),
                                Text(
                                  level.titleSpanish,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Row(
                                  children: List.generate(3, (s) {
                                    return Icon(
                                      s < stars
                                          ? Icons.star_rounded
                                          : Icons.star_outline_rounded,
                                      color: s < stars
                                          ? const Color(0xFFF9A825)
                                          : Colors.grey.shade300,
                                      size: 20,
                                    );
                                  }),
                                ),
                              ],
                            ),
                          ),
                          Icon(
                            stars == 3
                                ? Icons.check_circle_rounded
                                : Icons.play_circle_rounded,
                            color: stars == 3
                                ? const Color(0xFF43A047)
                                : Color(level.color),
                            size: 32,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}