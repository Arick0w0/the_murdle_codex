import '../repositories/history_repository.dart';
import '../entities/case_log_entry.dart';

class AddHistoryEntry {
  final HistoryRepository repository;

  AddHistoryEntry(this.repository);

  void call(CaseLogEntry entry) {
    repository.addEntry(entry);
  }
}
