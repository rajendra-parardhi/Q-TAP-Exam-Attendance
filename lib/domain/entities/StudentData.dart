import 'package:equatable/equatable.dart';

class StudentData extends Equatable {
  final int attendanceId;
  final int examId;
  final String qid;
  final String status;
  final String verificationMode;
  final String markedAt;
  final String markedBy;
  final String? reason;
  final int? currentExamId;
  final String createdAt;
  final String htno;
  final String name;

  const StudentData({
    required this.attendanceId,
    required this.examId,
    required this.qid,
    required this.status,
    required this.verificationMode,
    required this.markedAt,
    required this.markedBy,
    this.reason,
    this.currentExamId,
    required this.createdAt,
    required this.htno,
    required this.name,
  });

  factory StudentData.fromJson(Map<String, dynamic> json) {
    return StudentData(
      attendanceId: json['attendance_id'] ?? 0,
      examId: json['exam_id'] ?? 0,
      qid: json['qid'] ?? '',
      status: json['status'] ?? '',
      verificationMode: json['verification_mode'] ?? '',
      markedAt: json['marked_at'] ?? '',
      markedBy: json['marked_by'] ?? '',
      reason: json['reason'],
      currentExamId: json['current_exam_id'],
      createdAt: json['created_at'] ?? '',
      htno: json['htno'] ?? '',
      name: json['name'] ?? '',
    );
  }

  @override
  List<Object?> get props => [
    attendanceId,
    examId,
    qid,
    status,
    verificationMode,
    markedAt,
    markedBy,
    reason,
    currentExamId,
    createdAt,
    htno,
    name,
  ];
}