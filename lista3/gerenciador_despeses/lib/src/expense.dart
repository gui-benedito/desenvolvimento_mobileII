class Expense {
  const Expense({
    required this.description,
    required this.value,
    required this.createdAt,
  });

  final String description;
  final double value;
  final DateTime createdAt;

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'description': description,
      'value': value,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory Expense.fromJson(Map<String, dynamic> json) {
    final Object? rawValue = json['value'];
    final double parsedValue = rawValue is num
        ? rawValue.toDouble()
        : double.tryParse(rawValue?.toString() ?? '0') ?? 0;

    return Expense(
      description: (json['description'] as String? ?? '').trim(),
      value: parsedValue,
      createdAt: DateTime.tryParse(json['createdAt'] as String? ?? '') ??
          DateTime.now(),
    );
  }
}
