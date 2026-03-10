import 'package:flutter/material.dart';
import 'package:tarrot_checker/data/models/reading_result_model.dart';
import 'package:tarrot_checker/data/repositories/history_repository.dart';

/// ViewModel for managing reading history.
class HistoryViewModel extends ChangeNotifier {
  final HistoryRepository _historyRepo;

  List<ReadingResultModel> _readings = [];
  List<ReadingResultModel> get readings => List.unmodifiable(_readings);

  HistoryViewModel(this._historyRepo) {
    loadHistory();
  }

  /// Load reading history from local storage.
  void loadHistory() {
    _readings = _historyRepo.loadHistory();
    notifyListeners();
  }

  /// Clear all history.
  Future<void> clearHistory() async {
    await _historyRepo.clearHistory();
    _readings = [];
    notifyListeners();
  }

  /// Delete a specific reading.
  Future<void> deleteReading(String id) async {
    await _historyRepo.deleteReading(id);
    _readings.removeWhere((r) => r.id == id);
    notifyListeners();
  }

  bool get isEmpty => _readings.isEmpty;
  int get count => _readings.length;
}
