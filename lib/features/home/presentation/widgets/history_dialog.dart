import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../history/presentation/providers/history_provider.dart';
import 'case_detail_dialog.dart';

void showHistoryDialog(BuildContext context, WidgetRef ref) {
  showModalBottomSheet(
    context: context,
    backgroundColor: const Color(0xFFFDFBF7),
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
    ),
    builder: (context) {
      return Consumer(
        builder: (context, ref, child) {
          final historyState = ref.watch(historyProvider);
          final groupedHistory = historyState.groupedEntries;

          return DraggableScrollableSheet(
            initialChildSize: 0.6,
            minChildSize: 0.4,
            maxChildSize: 0.9,
            expand: false,
            builder: (context, scrollController) {
              return Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "CASE LOG ARCHIVE",
                          style: TextStyle(
                            fontFamily: 'Courier',
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.close),
                          onPressed: () => Navigator.pop(context),
                        ),
                      ],
                    ),
                  ),
                  const Divider(height: 1, color: Colors.black26),
                  Expanded(
                    child: historyState.isLoading
                        ? const Center(
                            child: CircularProgressIndicator(
                              color: Color(0xFF8B0000), // Colors.red.shade900
                            ),
                          )
                        : groupedHistory.isEmpty
                        ? const Center(
                            child: Text(
                              "NO PRIOR CASES FOUND",
                              style: TextStyle(
                                fontFamily: 'Courier',
                                color: Colors.grey,
                              ),
                            ),
                          )
                        : ListView.builder(
                            controller: scrollController,
                            itemCount: groupedHistory.length,
                            itemBuilder: (context, index) {
                              String caseNum = groupedHistory.keys.elementAt(
                                index,
                              );
                              List<dynamic> entries = groupedHistory[caseNum]!;

                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    width: double.infinity,
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 16,
                                      vertical: 8,
                                    ),
                                    color: Colors.black.withOpacity(0.05),
                                    child: Text(
                                      "CASE FILE #$caseNum",
                                      style: TextStyle(
                                        fontFamily: 'Courier',
                                        fontWeight: FontWeight.bold,
                                        color: Colors.red.shade900,
                                        letterSpacing: 1.2,
                                      ),
                                    ),
                                  ),
                                  ...entries.map(
                                    (entry) => ListTile(
                                      onTap: () =>
                                          showCaseDetailDialog(context, entry),
                                      leading: Icon(
                                        entry.type == "DECODER"
                                            ? Icons.lock_open
                                            : Icons.shuffle,
                                        color: Colors.black87,
                                        size: 20,
                                      ),
                                      title: Text(
                                        entry.input,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          fontFamily: 'Courier',
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      subtitle: Text(
                                        entry.output,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontFamily: 'Courier',
                                          fontSize: 12,
                                          color: Colors.grey.shade700,
                                        ),
                                      ),
                                      trailing: Text(
                                        "${entry.timestamp.hour.toString().padLeft(2, '0')}:${entry.timestamp.minute.toString().padLeft(2, '0')}",
                                        style: TextStyle(
                                          fontSize: 10,
                                          color: Colors.grey.shade500,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              );
                            },
                          ),
                  ),
                ],
              );
            },
          );
        },
      );
    },
  );
}
