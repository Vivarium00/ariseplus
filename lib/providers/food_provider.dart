import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';
import '../models/food_entry.dart';

class FoodProvider extends ChangeNotifier {
  List<FoodEntry> _entries = [];
  static const _key = 'food_data';
  final _uuid = const Uuid();

  List<FoodEntry> get allEntries => _entries;

  List<FoodEntry> get todayEntries {
    final t = DateTime.now();
    return _entries.where((e)=>e.date.year==t.year&&e.date.month==t.month&&e.date.day==t.day).toList();
  }

  int get todayCalories => todayEntries.fold(0,(s,e)=>s+e.calories);
  double get todayProteins => todayEntries.fold(0.0,(s,e)=>s+e.proteins);
  double get todayCarbs    => todayEntries.fold(0.0,(s,e)=>s+e.carbs);
  double get todayFats     => todayEntries.fold(0.0,(s,e)=>s+e.fats);

  Map<String,List<FoodEntry>> get byMeal {
    final meals = {'Desayuno':[], 'Almuerzo':[], 'Cena':[], 'Snack':[]};
    for (final e in todayEntries) {
      (meals[e.mealType] ??= []).add(e);
    }
    return meals.map((k, v) => MapEntry(k, List<FoodEntry>.from(v)));
  }

  Future<void> loadData() async {
    final prefs = await SharedPreferences.getInstance();
    final data  = prefs.getString(_key);
    if (data != null) _entries = (jsonDecode(data) as List).map((e)=>FoodEntry.fromJson(e)).toList();
    notifyListeners();
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, jsonEncode(_entries.map((e)=>e.toJson()).toList()));
  }

  void addEntry(String name, String mealType, int calories, double proteins, double carbs, double fats) {
    _entries.add(FoodEntry(
      id:_uuid.v4(), name:name, mealType:mealType,
      calories:calories, proteins:proteins, carbs:carbs, fats:fats,
      date:DateTime.now(),
    ));
    _save(); notifyListeners();
  }

  void deleteEntry(String id) {
    _entries.removeWhere((e)=>e.id==id);
    _save(); notifyListeners();
  }
}



