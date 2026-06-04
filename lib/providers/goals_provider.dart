import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';
import '../models/goal.dart';

class GoalsProvider extends ChangeNotifier {
  List<Goal> _goals = [];
  static const _key = 'goals_data';
  final _uuid = const Uuid();

  List<Goal> get goals          => _goals;
  List<Goal> get activeGoals    => _goals.where((g)=>!g.isCompleted).toList();
  List<Goal> get completedGoals => _goals.where((g)=> g.isCompleted).toList();

  Future<void> loadData() async {
    final prefs = await SharedPreferences.getInstance();
    final data  = prefs.getString(_key);
    _goals = data != null
        ? (jsonDecode(data) as List).map((e)=>Goal.fromJson(e)).toList()
        : _defaults();
    notifyListeners();
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, jsonEncode(_goals.map((g)=>g.toJson()).toList()));
  }

  void addGoal(String title, String desc, String cat, DateTime? deadline) {
    _goals.add(Goal(id:_uuid.v4(), title:title, description:desc,
                    category:cat, deadline:deadline, createdAt:DateTime.now()));
    _save(); notifyListeners();
  }

  void updateProgress(String id, double p) {
    final g = _goals.firstWhere((x)=>x.id==id);
    g.progress = p.clamp(0.0,1.0);
    if (g.progress>=1.0) g.isCompleted=true;
    _save(); notifyListeners();
  }

  void deleteGoal(String id) {
    _goals.removeWhere((g)=>g.id==id);
    _save(); notifyListeners();
  }

  List<Goal> _defaults() => [
    Goal(id:_uuid.v4(), title:'Aprender Flutter avanzado', description:'Curso + proyectos', progress:0.72, createdAt:DateTime.now().subtract(const Duration(days:30)), category:'Educación'),
    Goal(id:_uuid.v4(), title:'Correr 5km sin parar',      description:'Entrenamiento prog', progress:0.45, createdAt:DateTime.now().subtract(const Duration(days:20)), category:'Salud'),
    Goal(id:_uuid.v4(), title:'Leer 12 libros este año',   description:'Un libro por mes',  progress:0.58, createdAt:DateTime.now().subtract(const Duration(days:60)), category:'Personal'),
  ];
}


