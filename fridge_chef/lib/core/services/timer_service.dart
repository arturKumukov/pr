import 'dart:async';
import 'package:flutter/foundation.dart';

class TimerService extends ChangeNotifier {
  Timer? _timer;
  int _secondsRemaining = 0;
  bool _isActive = false;

  int get secondsRemaining => _secondsRemaining;
  bool get isActive => _isActive;

  void startTimer(int minutes) {
    _timer?.cancel();
    _secondsRemaining = minutes * 60;
    _isActive = true;
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (_secondsRemaining <= 0) {
        t.cancel();
        _isActive = false;
        notifyListeners();
        return;
      }
      _secondsRemaining--;
      notifyListeners();
    });
    notifyListeners();
  }

  void pauseTimer() {
    _timer?.cancel();
    _isActive = false;
    notifyListeners();
  }

  void stopTimer() {
    _timer?.cancel();
    _isActive = false;
    _secondsRemaining = 0;
    notifyListeners();
  }

  void addTime(int minutes) {
    _secondsRemaining += minutes * 60;
    notifyListeners();
  }
}


