import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';
import '../models/habit.dart';

class HabitsProvider extends ChangeNotifier {
  List<Habit> _habits = [];
  static const _key = 'habits_data_v2';
  final _uuid = const Uuid();

  List<Habit> get habits => _habits.where((h) => h.isActive).toList();
  int get todayCompleted => habits.where((h) => h.isCompletedToday()).length;
  int get totalStreak => habits.isEmpty ? 0
      : habits.map((h) => h.currentStreak).reduce((a, b) => a > b ? a : b);

  Future<void> loadData() async {
    final prefs = await SharedPreferences.getInstance();
    final data  = prefs.getString(_key);
    _habits = data != null
        ? (jsonDecode(data) as List).map((e) => Habit.fromJson(e)).toList()
        : _defaults();
    notifyListeners();
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, jsonEncode(_habits.map((h) => h.toJson()).toList()));
  }

  void toggleHabit(String id) {
    final h = _habits.firstWhere((x) => x.id == id);
    final t = DateTime.now();
    if (h.isCompletedToday()) {
      h.completedDates.removeWhere((d) =>
          d.year == t.year && d.month == t.month && d.day == t.day);
    } else {
      h.completedDates.add(DateTime.now());
    }
    _save();
    notifyListeners();
  }

  void addHabit(String name, String icon, String color, String cat) {
    _habits.add(Habit(
        id: _uuid.v4(), name: name, icon: icon,
        colorHex: color, category: cat));
    _save();
    notifyListeners();
  }

  void deleteHabit(String id) {
    _habits.firstWhere((h) => h.id == id).isActive = false;
    _save();
    notifyListeners();
  }

  Map<String, int> getWeeklyData() {
    final now  = DateTime.now();
    final keys = ['L', 'M', 'X', 'J', 'V', 'S', 'D'];
    final map  = <String, int>{for (var k in keys) k: 0};
    for (int i = 6; i >= 0; i--) {
      final day = now.subtract(Duration(days: i));
      int count = 0;
      for (final h in habits) {
        if (h.completedDates.any((d) =>
            d.year == day.year && d.month == day.month && d.day == day.day)) {
          count++;
        }
      }
      map[keys[6 - i]] = count;
    }
    return map;
  }

  List<Habit> _defaults() => [
    Habit(id: _uuid.v4(), name: 'Meditar 10 minutos',    icon: 'meditar',   colorHex: '#1D9E75', category: 'Bienestar'),
    Habit(id: _uuid.v4(), name: 'Leer 20 paginas',       icon: 'leer',      colorHex: '#7F77DD', category: 'Educacion'),
    Habit(id: _uuid.v4(), name: 'Ejercicio 30 min',      icon: 'ejercicio', colorHex: '#D85A30', category: 'Salud'),
    Habit(id: _uuid.v4(), name: 'Beber 2L de agua',      icon: 'agua',      colorHex: '#378ADD', category: 'Salud'),
    Habit(id: _uuid.v4(), name: 'Escribir en el diario', icon: 'diario',    colorHex: '#EF9F27', category: 'Reflexion'),
  ];
}
