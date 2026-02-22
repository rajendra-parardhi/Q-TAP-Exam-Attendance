class Totals {
  final int total;
  final int present;
  final int absent;

  Totals({
    required this.total,
    required this.present,
    required this.absent,
  });

  factory Totals.fromJson(Map<String, dynamic> json) {
    return Totals(
      total: json['total'] ?? 0,
      present: json['present'] ?? 0,
      absent: json['absent'] ?? 0,
    );
  }
}
