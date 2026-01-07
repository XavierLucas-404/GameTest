import 'dart:async';
import 'package:flutter/material.dart';

class SpeedReadingController extends ChangeNotifier {
  List<String> _words = [];
  int _currentWordIndex = 0;
  int _wpm = 250;
  bool _isPlaying = false;
  Timer? _timer;
  int _totalWordsRead = 0;

  List<String> get words => _words;
  int get currentWordIndex => _currentWordIndex;
  int get wpm => _wpm;
  bool get isPlaying => _isPlaying;
  int get totalWordsRead => _totalWordsRead;
  
  String get currentWord => _words.isNotEmpty && _currentWordIndex < _words.length
      ? _words[_currentWordIndex]
      : '';

  double get progress => _words.isEmpty ? 0.0 : (_currentWordIndex + 1) / _words.length;

  bool get hasNext => _currentWordIndex < _words.length - 1;
  bool get hasPrevious => _currentWordIndex > 0;

  void loadText(String text) {
    stop();
    _words = text.split(RegExp(r'\s+'))
        .where((word) => word.isNotEmpty)
        .toList();
    _currentWordIndex = 0;
    _totalWordsRead = 0;
    notifyListeners();
  }

  void play() {
    if (_words.isEmpty || _isPlaying) return;
    
    _isPlaying = true;
    _startTimer();
    notifyListeners();
  }

  void pause() {
    _isPlaying = false;
    _timer?.cancel();
    _timer = null;
    notifyListeners();
  }

  void stop() {
    _isPlaying = false;
    _timer?.cancel();
    _timer = null;
    _currentWordIndex = 0;
    notifyListeners();
  }

  void nextWord() {
    if (hasNext) {
      _currentWordIndex++;
      if (_currentWordIndex > _totalWordsRead) {
        _totalWordsRead = _currentWordIndex;
      }
      notifyListeners();
    } else {
      pause();
    }
  }

  void previousWord() {
    if (hasPrevious) {
      _currentWordIndex--;
      notifyListeners();
    }
  }

  void setWPM(int value) {
    if (value < 50 || value > 1000) return;
    
    final wasPlaying = _isPlaying;
    if (wasPlaying) {
      pause();
    }
    
    _wpm = value;
    
    if (wasPlaying) {
      play();
    } else {
      notifyListeners();
    }
  }

  void increaseWPM() {
    setWPM(_wpm + 50);
  }

  void decreaseWPM() {
    setWPM(_wpm - 50);
  }

  void _startTimer() {
    _timer?.cancel();
    
    final interval = _calculateInterval();
    _timer = Timer.periodic(interval, (_) {
      if (_currentWordIndex < _words.length - 1) {
        _currentWordIndex++;
        if (_currentWordIndex > _totalWordsRead) {
          _totalWordsRead = _currentWordIndex;
        }
        notifyListeners();
      } else {
        pause();
      }
    });
  }

  Duration _calculateInterval() {
    final millisecondsPerWord = (60000 / _wpm).round();
    return Duration(milliseconds: millisecondsPerWord);
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
