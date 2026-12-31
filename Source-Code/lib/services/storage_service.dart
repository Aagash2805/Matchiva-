import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../core/app_constants.dart';
import '../models/calculation_record.dart';

class StorageService {
  StorageService({SharedPreferences? prefs}) : this._(prefs);
  StorageService._(this._prefs);

  SharedPreferences? _prefs;

  Future<SharedPreferences> _getPrefs() async {
    return _prefs ??= await SharedPreferences.getInstance();
  }

  Future<List<CalculationRecord>> loadHistory() async {
    final prefs = await _getPrefs();
    final rawList = prefs.getStringList(AppConstants.historyStorageKey);
    if (rawList == null || rawList.isEmpty) return [];

    return rawList
        .map((item) => CalculationRecord.fromJson(
              jsonDecode(item) as Map<String, dynamic>,
            ))
        .toList();
  }

  Future<void> saveHistory(List<CalculationRecord> records) async {
    final prefs = await _getPrefs();
    final encoded = records.map((r) => jsonEncode(r.toJson())).toList();
    await prefs.setStringList(AppConstants.historyStorageKey, encoded);
  }

  Future<void> addRecord(CalculationRecord record) async {
    final current = await loadHistory();
    await saveHistory([record, ...current]);
  }

  Future<void> deleteRecord(String id) async {
    final current = await loadHistory();
    await saveHistory(current.where((r) => r.id != id).toList());
  }

  Future<void> clearHistory() async {
    final prefs = await _getPrefs();
    await prefs.remove(AppConstants.historyStorageKey);
  }
}
