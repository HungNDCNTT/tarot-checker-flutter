import 'package:shared_preferences/shared_preferences.dart';
import 'package:tarrot_checker/data/models/reading_result_model.dart';

/// Repository for persisting reading history using SharedPreferences.
/// Keeps only the 5 most recent readings.
class HistoryRepository {
  static const String _historyKey = 'tarot_reading_history';
  static const int _maxHistory = 5;

  final SharedPreferences _prefs;

  HistoryRepository(this._prefs);

  /// Load all saved readings (up to 5).
  List<ReadingResultModel> loadHistory() {
    final jsonList = _prefs.getStringList(_historyKey);
    if (jsonList == null || jsonList.isEmpty) return [];

    return jsonList
        .map((str) {
          try {
            return ReadingResultModel.decode(str);
          } catch (_) {
            return null;
          }
        })
        .whereType<ReadingResultModel>()
        .toList();
  }

  /// Save a new reading. Automatically removes oldest entries beyond 5.
  Future<void> saveReading(ReadingResultModel reading) async {
    final history = loadHistory();
    history.insert(0, reading);

    // Keep only the most recent entries
    while (history.length > _maxHistory) {
      history.removeLast();
    }

    final jsonList = history.map((r) => r.encode()).toList();
    await _prefs.setStringList(_historyKey, jsonList);
  }

  /// Clear all history.
  Future<void> clearHistory() async {
    await _prefs.remove(_historyKey);
  }

  /// Delete a specific reading by ID.
  Future<void> deleteReading(String id) async {
    final history = loadHistory();
    history.removeWhere((r) => r.id == id);
    final jsonList = history.map((r) => r.encode()).toList();
    await _prefs.setStringList(_historyKey, jsonList);
  }
}
