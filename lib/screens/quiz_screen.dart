import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:math';
import '../data/levels_data.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  late List<WordItem> _allWords;
  late WordItem _currentWord;
  late List<WordItem> _options;
  int _score = 0;
  int _questionNumber = 0;
  int _totalQuestions = 10;
  String? _selectedAnswer;
  bool _answered = false;

  @override
  void initState() {
    super.initState();
    _allWords = levels.expand((l) => l.words).toList();
    _loadQuestion();
  }

  void _loadQuestion() {
    final random = Random();
    _allWords.shuffle(random);
    _currentWord = _allWords.first;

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

  void _showResult() async {
    final prefs = await SharedPreferences.getInstance();
    final name = prefs.getString('student_name') ?? 'Campeón';

    final message = _score >= 7
        ? '🎉 ¡Felicidades $name!\n¡Eres un genio del inglés!'
        : _score >= 5
        ? '👍 ¡Bien $name!\nSigue practicando y lo lograrás'
        : '💪 ¡Tú puedes $name!\nInténtalo de nuevo';

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          message,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 20),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '$_score / $_totalQuestions',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.bold,
                color: Color(0xFFE65100),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'respuestas correctas',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                _score = 0;
                _questionNumber = 0;
                _loadQuestion();
              });
            },
            child: const Text(
              'Jugar de nuevo',
              style: TextStyle(
                fontSize: 16,
                color: Color(0xFFE65100),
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
                  const Icon(Icons.quiz, color: Colors.white, size: 40),
                  const SizedBox(height: 6),
                  const Text(
                    'Quiz',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Pregunta ${_questionNumber + 1}/$_totalQuestions',
                        style: const TextStyle(color: Colors.white, fontSize: 14),
                      ),
                      Text(
                        '$_score puntos',
                        style: const TextStyle(color: Colors.white, fontSize: 14),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: LinearProgressIndicator(
                      value: (_questionNumber + 1) / _totalQuestions,
                      backgroundColor: Colors.white.withOpacity(0.3),
                      valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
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
                            color: Colors.orange.withOpacity(0.2),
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