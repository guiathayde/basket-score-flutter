import 'package:flutter/material.dart';

class MainViewModel extends ChangeNotifier {
  int _scoreTeam1 = 0;
  int _scoreTeam2 = 0;

  int? _lastShotTeam;
  int _lastShotPoints = 0;

  int get scoreTeam1 => _scoreTeam1;
  int get scoreTeam2 => _scoreTeam2;

  bool get canUndo => _lastShotTeam != null;

  void addPoints(int team, int points) {
    if (team == 1) {
      _scoreTeam1 += points;
    } else {
      _scoreTeam2 += points;
    }
    _lastShotTeam = team;
    _lastShotPoints = points;
    notifyListeners();
  }

  void undoLastShot() {
    if (_lastShotTeam == 1) {
      _scoreTeam1 -= _lastShotPoints;
    } else if (_lastShotTeam == 2) {
      _scoreTeam2 -= _lastShotPoints;
    }
    _lastShotTeam = null;
    _lastShotPoints = 0;
    notifyListeners();
  }

  void resetScore() {
    _scoreTeam1 = 0;
    _scoreTeam2 = 0;
    _lastShotTeam = null;
    _lastShotPoints = 0;
    notifyListeners();
  }
}
