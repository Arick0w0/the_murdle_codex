import '../entities/case_log_entry.dart';

abstract class HistoryRepository {
  List<CaseLogEntry> getAllEntries();
  void addEntry(CaseLogEntry entry);
  void clearAll();
  Map<String, List<CaseLogEntry>> getGroupedByCaseNumber();
}
