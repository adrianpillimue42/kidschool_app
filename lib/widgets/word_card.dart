import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import '../data/levels_data.dart';

class WordCard extends StatefulWidget {
  final WordItem word;
  final int levelColor;

  const WordCard({super.key, required this.word, required this.levelColor});

  @override
  State<WordCard> createState() => _WordCardState();
}

class _WordCardState extends State<WordCard> {
  final FlutterTts _tts = FlutterTts();
  bool _isPlaying = false;

  @override
  void initState() {
    super.initState();
    _tts.setLanguage('en-US');
    _tts.setSpeechRate(0.4);
    _tts.setPitch(1.1);
    _tts.setVolume(1.0);
  }

  void _speak() async {
    if (_isPlaying) return;
    setState(() => _isPlaying = true);

    final word = widget.word.english
        .replaceAll(RegExp(r'^[A-Z] - '), '');

    await _tts.speak(word);
    await Future.delayed(const Duration(milliseconds: 1500));

    if (mounted) setState(() => _isPlaying = false);
  }

  @override
  void dispose() {
    _tts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _speak,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: _isPlaying
              ? Border.all(color: Color(widget.levelColor), width: 2)
              : null,
          boxShadow: [
            BoxShadow(
              color: _isPlaying
                  ? Color(widget.levelColor).withOpacity(0.3)
                  : Colors.black.withOpacity(0.08),
              blurRadius: _isPlaying ? 12 : 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (widget.word.colorHex != null)
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: Color(int.parse(
                      'FF${widget.word.colorHex}', radix: 16)),
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.black12, width: 1),
                ),
              )
            else
              Text(widget.word.emoji,
                  style: const TextStyle(fontSize: 50)),
            const SizedBox(height: 8),
            Text(
              widget.word.english,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(widget.levelColor),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              widget.word.spanish,
              style: const TextStyle(
                  fontSize: 13, color: Color(0xFF757575)),
            ),
            const SizedBox(height: 6),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              child: _isPlaying
                  ? Icon(Icons.volume_up_rounded,
                  key: const ValueKey('on'),
                  color: Color(widget.levelColor),
                  size: 18)
                  : Icon(Icons.volume_up_outlined,
                  key: const ValueKey('off'),
                  color: Colors.grey.shade400,
                  size: 18),
            ),
          ],
        ),
      ),
    );
  }
}