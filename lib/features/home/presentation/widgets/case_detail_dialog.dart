import 'package:flutter/material.dart';
import '../../../history/domain/entities/case_log_entry.dart';

void showCaseDetailDialog(BuildContext context, CaseLogEntry entry) {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      backgroundColor: const Color(0xFFFDFBF7),
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      title: Row(
        children: [
          Icon(
            entry.type == "DECODER" ? Icons.lock_open : Icons.shuffle,
            color: Colors.red.shade900,
          ),
          const SizedBox(width: 8),
          Text(
            entry.type,
            style: const TextStyle(
              fontFamily: 'Courier',
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
      content: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                const Text(
                  "CASE NO: ",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                ),
                Text(
                  entry.caseNumber,
                  style: const TextStyle(
                    fontFamily: 'Courier',
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            const Text(
              "INPUT:",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
            ),
            const SizedBox(height: 4),
            SelectableText(
              entry.input,
              style: const TextStyle(fontFamily: 'Courier', fontSize: 16),
            ),
            const SizedBox(height: 16),
            const Text(
              "OUTPUT:",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
            ),
            const SizedBox(height: 4),
            SelectableText(
              entry.output,
              style: const TextStyle(
                fontFamily: 'Courier',
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              "LOGGED AT: ${entry.timestamp.toString().split('.')[0]}",
              style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text("CLOSE", style: TextStyle(color: Colors.red.shade900)),
        ),
      ],
    ),
  );
}
