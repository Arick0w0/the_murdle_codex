import '../repositories/history_repository.dart';
import '../entities/case_log_entry.dart';

class GetHistoryEntries {
  final HistoryRepository repository;

  GetHistoryEntries(this.repository);

  Map<String, List<CaseLogEntry>> call() {
    return repository.getGroupedByCaseNumber();
  }
}
