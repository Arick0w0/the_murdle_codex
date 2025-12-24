import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../../data/repositories/history_repository_impl.dart';
import '../../domain/usecases/add_history_entry.dart';
import '../../domain/usecases/get_history_entries.dart';
import '../../domain/entities/case_log_entry.dart';

final historyRepositoryProvider = Provider((ref) => HistoryRepositoryImpl());

final addHistoryEntryUseCaseProvider = Provider((ref) {
  final repository = ref.watch(historyRepositoryProvider);
  return AddHistoryEntry(repository);
});

final getHistoryEntriesUseCaseProvider = Provider((ref) {
  final repository = ref.watch(historyRepositoryProvider);
  return GetHistoryEntries(repository);
});

class HistoryState {
  final Map<String, List<CaseLogEntry>> groupedEntries;
  final bool isLoading;

  HistoryState({this.groupedEntries = const {}, this.isLoading = false});

  HistoryState copyWith({
    Map<String, List<CaseLogEntry>>? groupedEntries,
    bool? isLoading,
  }) {
    return HistoryState(
      groupedEntries: groupedEntries ?? this.groupedEntries,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

class HistoryNotifier extends StateNotifier<HistoryState> {
  final AddHistoryEntry addHistoryEntryUseCase;
  final GetHistoryEntries getHistoryEntriesUseCase;
  final HistoryRepositoryImpl repository;

  HistoryNotifier(
    this.addHistoryEntryUseCase,
    this.getHistoryEntriesUseCase,
    this.repository,
  ) : super(HistoryState(isLoading: true)) {
    _init();
  }

  Future<void> _init() async {
    await repository.init();
    _refreshHistory();
  }

  void addEntry(String caseNumber, String type, String input, String output) {
    if (input.trim().isEmpty) return;

    final entry = CaseLogEntry(
      caseNumber: caseNumber.isEmpty ? "UNKNOWN" : caseNumber,
      type: type,
      input: input,
      output: output,
    );

    addHistoryEntryUseCase(entry);
    _refreshHistory();
  }

  void _refreshHistory() {
    final grouped = getHistoryEntriesUseCase();
    state = state.copyWith(groupedEntries: grouped, isLoading: false);
  }

  void clear() {
    state = HistoryState(isLoading: false);
  }
}

final historyProvider = StateNotifierProvider<HistoryNotifier, HistoryState>((
  ref,
) {
  final addEntry = ref.watch(addHistoryEntryUseCaseProvider);
  final getEntries = ref.watch(getHistoryEntriesUseCaseProvider);
  final repository = ref.watch(historyRepositoryProvider);
  return HistoryNotifier(addEntry, getEntries, repository);
});
