import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lunara/features/cycle_tracker/models/symptom_log.dart';
import 'package:lunara/core/services/database_service.dart';

final symptomLogsProvider = StateNotifierProvider<SymptomLogsNotifier, List<SymptomLog>>((ref) {
  return SymptomLogsNotifier();
});

class SymptomLogsNotifier extends StateNotifier<List<SymptomLog>> {
  SymptomLogsNotifier() : super([]) {
    _loadSymptomLogs();
  }

  void _loadSymptomLogs() {
    state = DatabaseService.getAllSymptomLogs();
  }

  Future<void> saveSymptomLog(SymptomLog symptomLog) async {
    await DatabaseService.saveSymptomLog(symptomLog);
    _loadSymptomLogs();
  }

  Future<void> updateSymptomLog(SymptomLog symptomLog) async {
    await DatabaseService.saveSymptomLog(symptomLog);
    _loadSymptomLogs();
  }

  Future<void> deleteSymptomLog(String id) async {
    // Note: You'll need to implement delete functionality in DatabaseService
    _loadSymptomLogs();
  }

  List<SymptomLog> getSymptomLogsByDateRange(DateTime start, DateTime end) {
    return DatabaseService.getSymptomLogsByDateRange(start, end);
  }
}
