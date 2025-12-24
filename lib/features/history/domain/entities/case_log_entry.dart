import 'dart:convert';

class CaseLogEntry {
  final DateTime timestamp;
  final String caseNumber;
  final String type;
  final String input;
  final String output;

  CaseLogEntry({
    required this.caseNumber,
    required this.type,
    required this.input,
    required this.output,
    DateTime? timestamp,
  }) : timestamp = timestamp ?? DateTime.now();

  CaseLogEntry copyWith({
    DateTime? timestamp,
    String? caseNumber,
    String? type,
    String? input,
    String? output,
  }) {
    return CaseLogEntry(
      caseNumber: caseNumber ?? this.caseNumber,
      type: type ?? this.type,
      input: input ?? this.input,
      output: output ?? this.output,
      timestamp: timestamp ?? this.timestamp,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'timestamp': timestamp.millisecondsSinceEpoch,
      'caseNumber': caseNumber,
      'type': type,
      'input': input,
      'output': output,
    };
  }

  factory CaseLogEntry.fromMap(Map<String, dynamic> map) {
    return CaseLogEntry(
      timestamp: DateTime.fromMillisecondsSinceEpoch(map['timestamp']),
      caseNumber: map['caseNumber'] ?? '',
      type: map['type'] ?? '',
      input: map['input'] ?? '',
      output: map['output'] ?? '',
    );
  }

  String toJson() => json.encode(toMap());

  factory CaseLogEntry.fromJson(String source) =>
      CaseLogEntry.fromMap(json.decode(source));
}
