import 'attandance_state.dart';

class AttendanceWrongHall extends AttendanceState {
  final String message;
  final String htno;
  final int actualHallId;
  final int currentHallId;
  final Map<String, dynamic> body;

  AttendanceWrongHall({
    required this.message,
    required this.htno,
    required this.actualHallId,
    required this.currentHallId,
    required this.body,
  });
}