abstract class AttendanceEvent {}

class MarkStudentByTagEvent extends AttendanceEvent {
  final String tagId;
  final Map<String, dynamic> body;

  MarkStudentByTagEvent(this.tagId, this.body);
}

class MarkStudentManualEvent extends AttendanceEvent {
  final String studentId;
  final Map<String, dynamic> body;

  MarkStudentManualEvent(this.studentId, this.body);
}
