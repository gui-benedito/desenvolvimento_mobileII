class AttendanceRecord {
  const AttendanceRecord({
    this.id,
    required this.name,
    required this.createdAt,
  });

  final int? id;
  final String name;
  final DateTime createdAt;

  AttendanceRecord copyWith({int? id}) {
    return AttendanceRecord(
      id: id ?? this.id,
      name: name,
      createdAt: createdAt,
    );
  }

  Map<String, Object?> toMap() {
    return <String, Object?>{
      'id': id,
      'name': name,
      'created_at': createdAt.toIso8601String(),
    };
  }

  factory AttendanceRecord.fromMap(Map<String, Object?> map) {
    return AttendanceRecord(
      id: map['id'] as int?,
      name: (map['name'] as String? ?? '').trim(),
      createdAt: DateTime.tryParse(map['created_at'] as String? ?? '') ??
          DateTime.now(),
    );
  }
}
