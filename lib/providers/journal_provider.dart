import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';
import '../models/journal_entry.dart';

class JournalProvider extends ChangeNotifier {
  List<JournalEntry> _entries = [];
  static const _key = 'journal_data';
  final _uuid = const Uuid();

  List<JournalEntry> get entries =>
      List.from(_entries)..sort((a,b)=>b.date.compareTo(a.date));

  Future<void> loadData() async {
    final prefs = await SharedPreferences.getInstance();
    final data  = prefs.getString(_key);
    if (data != null) _entries = (jsonDecode(data) as List).map((e)=>JournalEntry.fromJson(e)).toList();
    notifyListeners();
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, jsonEncode(_entries.map((e)=>e.toJson()).toList()));
  }

  void addEntry(String content, String mood, List<String> tags) {
    _entries.add(JournalEntry(id:_uuid.v4(), content:content, mood:mood, date:DateTime.now(), tags:tags));
    _save(); notifyListeners();
  }

  void deleteEntry(String id) {
    _entries.removeWhere((e)=>e.id==id);
    _save(); notifyListeners();
  }
}


