import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../domain/entities/case_log_entry.dart';
import '../../domain/repositories/history_repository.dart';

class HistoryRepositoryImpl implements HistoryRepository {
  static const String _storageKey = 'case_history';
  final List<CaseLogEntry> _entries = [];
  SharedPreferences? _prefs;

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
    _loadFromStorage();
  }

  void _loadFromStorage() {
    if (_prefs == null) return;
    final String? jsonString = _prefs!.getString(_storageKey);
    if (jsonString != null) {
      try {
        final List<dynamic> decoded = json.decode(jsonString);
        _entries.clear();
        _entries.addAll(decoded.map((e) => CaseLogEntry.fromMap(e)).toList());
      } catch (e) {
        print('Error loading history: $e');
      }
    }
  }

  Future<void> _saveToStorage() async {
    if (_prefs == null) return;
    try {
      final String jsonString = json.encode(
        _entries.map((e) => e.toMap()).toList(),
      );
      await _prefs!.setString(_storageKey, jsonString);
    } catch (e) {
      print('Error saving history: $e');
    }
  }

  @override
  List<CaseLogEntry> getAllEntries() {
    return List.unmodifiable(_entries);
  }

  @override
  void addEntry(CaseLogEntry entry) {
    _entries.insert(0, entry);
    _saveToStorage();
  }

  @override
  void clearAll() {
    _entries.clear();
    _saveToStorage();
  }

  @override
  Map<String, List<CaseLogEntry>> getGroupedByCaseNumber() {
    final Map<String, List<CaseLogEntry>> grouped = {};

    for (var entry in _entries) {
      if (!grouped.containsKey(entry.caseNumber)) {
        grouped[entry.caseNumber] = [];
      }
      grouped[entry.caseNumber]!.add(entry);
    }

    return grouped;
  }
}
