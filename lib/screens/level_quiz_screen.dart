import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:math';
import '../data/levels_data.dart';

class LevelQuizScreen extends StatefulWidget {
  final Level level;
  final int levelIndex;

  const LevelQuizScreen({
    super.key,
    required this.level,
    required this.levelIndex,
  });

  @override
  State<LevelQuizScreen> createState() => _LevelQuizScreenState();
}

class _LevelQuizScreenState extends State<LevelQuizScreen> {
  late List<WordItem> _questions;
  late List<WordItem> _allWords;
  late WordItem _currentWord;
  late List<WordItem> _options;
  int _score = 0;
  int _questionNumber = 0;
  final int _totalQuestions = 5;
  String? _selectedAnswer;
  bool _answered = false;

  @override
  void initState() {
    super.initState();
    _allWords = levels.expand((l) => l.words).toList();
    final levelWords = List<WordItem>.from(widget.level.words)..shuffle();
    _questions = levelWords.take(_totalQuestions).toList();
    _loadQuestion();
  }

  void _loadQuestion() {
    final random = Random();
    _currentWord = _questions[_questionNumber];

    final wrongOptions = _allWords
        .where((w) => w.english != _currentWord.english)
        .toList()
      ..shuffle(random);

    _options = [_currentWord, ...wrongOptions.take(3)];
    _options.shuffle(random);
    _selectedAnswer = null;
    _answered = false;
  }

  void _answer(String answer) {
    if (_answered) return;
    setState(() {
      _selectedAnswer = answer;
      _answered = true;
      if (answer == _currentWord.english) _score++;
    });

    Future.delayed(const Duration(milliseconds: 1200), () {
      if (_questionNumber + 1 >= _totalQuestions) {
        _showResult();
      } else {
        setState(() {
          _questionNumber++;
          _loadQuestion();
        });
      }
    });
  }

  int _calculateStars() {
    if (_score >= 5) return 3;
    if (_score >= 3) return 2;
    if (_score >= 1) return 1;
    return 0;
  }

  void _showResult() async {
    final prefs = await SharedPreferences.getInstance();
    final name = prefs.getString('student_name') ?? 'Campeón';
    final stars = _calculateStars();

    final previousStars = prefs.getInt('stars_level_${widget.levelIndex}') ?? 0;
    if (stars > previousStars) {
      await prefs.setInt('stars_level_${widget.levelIndex}', stars);
    }

    final message = stars == 3
        ? '🌟 ¡Felicidades $name!\n¡Perfecto, eres increíble!'
        : stars == 2
        ? '⭐ ¡Muy bien $name!\n¡Casi lo logras!'
        : stars == 1
        ? '💪 ¡Buen intento $name!\n¡Sigue practicando!'
        : '😅 ¡Tú puedes $name!\n¡Inténtalo de nuevo!';

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(3, (s) {
                return Icon(
                  s < stars ? Icons.star_rounded : Icons.star_outline_rounded,
                  color: s < stars
                      ? const Color(0xFFF9A825)
                      : Colors.grey.shade300,
                  size: 44,
                );
              }),
            ),
            const SizedBox(height: 12),
            Text(
              '$_score / $_totalQuestions correctas',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16, color: Colors.grey),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: Text(
              'Volver',
              style: TextStyle(
                fontSize: 16,
                color: Color(widget.level.color),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                _score = 0;
                _questionNumber = 0;
                final levelWords = List<WordItem>.from(widget.level.words)
                  ..shuffle();
                _questions = levelWords.take(_totalQuestions).toList();
                _loadQuestion();
              });
            },
            child: Text(
              'Intentar de nuevo',
              style: TextStyle(
                fontSize: 16,
                color: Color(widget.level.color),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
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
              padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color(widget.level.color),
                    Color(widget.level.color).withOpacity(0.7),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: const Icon(Icons.arrow_back_ios,
                            color: Colors.white, size: 22),
                      ),
                      const SizedBox(width: 8),
                      Icon(widget.level.icon, color: Colors.white, size: 26),
                      const SizedBox(width: 8),
                      Text(
                        widget.level.title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Pregunta ${_questionNumber + 1}/$_totalQuestions',
                        style: const TextStyle(
                            color: Colors.white, fontSize: 14),
                      ),
                      Text(
                        '$_score puntos',
                        style: const TextStyle(
                            color: Colors.white, fontSize: 14),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: LinearProgressIndicator(
                      value: (_questionNumber + 1) / _totalQuestions,
                      backgroundColor: Colors.white.withOpacity(0.3),
                      valueColor:
                      const AlwaysStoppedAnimation<Color>(Colors.white),
                      minHeight: 8,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const SizedBox(height: 10),
                    const Text(
                      '¿Qué significa este emoji?',
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.grey,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Container(
                      width: 130,
                      height: 130,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: [
                          BoxShadow(
                            color: Color(widget.level.color).withOpacity(0.2),
                            blurRadius: 20,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: Center(
                        child: _currentWord.colorHex != null
                            ? Container(
                          width: 70,
                          height: 70,
                          decoration: BoxDecoration(
                            color: Color(int.parse(
                                'FF${_currentWord.colorHex}',
                                radix: 16)),
                            shape: BoxShape.circle,
                          ),
                        )
                            : Text(
                          _currentWord.emoji,
                          style: const TextStyle(fontSize: 64),
                        ),
                      ),
                    ),
                    const SizedBox(height: 32),
                    ...List.generate(_options.length, (i) {
                      final option = _options[i];
                      Color bgColor = Colors.white;
                      Color textColor = const Color(0xFF212121);

                      if (_answered) {
                        if (option.english == _currentWord.english) {
                          bgColor = const Color(0xFF43A047);
                          textColor = Colors.white;
                        } else if (option.english == _selectedAnswer) {
                          bgColor = const Color(0xFFE53935);
                          textColor = Colors.white;
                        }
                      }

                      return GestureDetector(
                        onTap: () => _answer(option.english),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.symmetric(
                              vertical: 16, horizontal: 20),
                          decoration: BoxDecoration(
                            color: bgColor,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.06),
                                blurRadius: 8,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              Text(
                                option.emoji,
                                style: const TextStyle(fontSize: 28),
                              ),
                              const SizedBox(width: 16),
                              Text(
                                option.english,
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: textColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}