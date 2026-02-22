import 'package:qtap_attandance/domain/entities/student.dart';

abstract class AttendanceState {}

class AttendanceInitial extends AttendanceState {}

class AttendanceLoading extends AttendanceState {}

class AttendanceSuccess extends AttendanceState {
  final StudentAttendance student;

  AttendanceSuccess(this.student);
}

class AttendanceFailure extends AttendanceState {
  final String message;

  AttendanceFailure(this.message);
}
