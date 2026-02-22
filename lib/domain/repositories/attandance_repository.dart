
import 'package:qtap_attandance/domain/entities/student.dart';

abstract class AttendanceRepository {

  Future<StudentAttendance> markStudentByTag(
      String tagId,
      Map<String, dynamic> body,
      );

  Future<StudentAttendance> markStudentManual(
      String studentId,
      Map<String, dynamic> body,
      );
}
