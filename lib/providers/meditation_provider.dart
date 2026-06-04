import 'dart:async';
import 'package:flutter/material.dart';

class MeditationSession {
  final String id, name, description;
  final int durationMinutes;
  const MeditationSession({
    required this.id,
    required this.name,
    required this.durationMinutes,
    required this.description,
  });
}

class MeditationProvider extends ChangeNotifier {
  int _secondsRemaining = 0, _totalSeconds = 0;
  int _totalMinutes = 0, _sessions = 0;
  bool _isRunning = false, _isPaused = false;
  Timer? _timer;
  String? _activeId;

  bool    get isRunning         => _isRunning;
  bool    get isPaused          => _isPaused;
  int     get secondsRemaining  => _secondsRemaining;
  int     get totalSeconds      => _totalSeconds;
  int     get totalMinutes      => _totalMinutes;
  int     get sessionsCompleted => _sessions;
  String? get activeSessionId   => _activeId;

  double get progress =>
      _totalSeconds == 0 ? 0 : 1 - (_secondsRemaining / _totalSeconds);

  String get timeDisplay {
    final m = _secondsRemaining ~/ 60;
    final s = _secondsRemaining % 60;
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  static const List<MeditationSession> sessions = [
    MeditationSession(id: '1', name: 'Respiracion 4-7-8',   durationMinutes: 5,  description: 'Inhala 4s, reten 7s, exhala 8s'),
    MeditationSession(id: '2', name: 'Relajacion matutina', durationMinutes: 10, description: 'Empieza el dia con claridad'),
    MeditationSession(id: '3', name: 'Body scan',           durationMinutes: 15, description: 'Recorre tu cuerpo conscientemente'),
    MeditationSession(id: '4', name: 'Visualizacion metas', durationMinutes: 10, description: 'Visualiza tus objetivos cumplidos'),
    MeditationSession(id: '5', name: 'Meditacion nocturna', durationMinutes: 20, description: 'Relaja la mente antes de dormir'),
    MeditationSession(id: '6', name: 'Gratitud',            durationMinutes: 8,  description: 'Reflexiona sobre lo que agradeces'),
  ];

  void startSession(MeditationSession s) {
    _timer?.cancel();
    _activeId = s.id;
    _totalSeconds = s.durationMinutes * 60;
    _secondsRemaining = _totalSeconds;
    _isRunning = true;
    _isPaused  = false;
    _tick();
    notifyListeners();
  }

  void _tick() {
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_secondsRemaining > 0) {
        _secondsRemaining--;
        notifyListeners();
      } else {
        _timer?.cancel();
        _isRunning = false;
        _sessions++;
        _totalMinutes += _totalSeconds ~/ 60;
        _activeId = null;
        notifyListeners();
      }
    });
  }

  void togglePause() {
    if (_isPaused) {
      _isPaused = false;
      _tick();
    } else {
      _isPaused = true;
      _timer?.cancel();
    }
    notifyListeners();
  }

  void stopSession() {
    _timer?.cancel();
    _isRunning = false;
    _isPaused  = false;
    _activeId  = null;
    _secondsRemaining = 0;
    notifyListeners();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
