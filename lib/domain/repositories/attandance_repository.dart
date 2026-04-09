
import 'package:qtap_attandance/domain/entities/AttendanceResponse.dart';
import 'package:qtap_attandance/domain/entities/student.dart';

abstract class AttendanceRepository {

  Future<AttendanceResponse> markStudentByTag(
      String tagId,
      Map<String, dynamic> body,
      );

  Future<AttendanceResponse> markStudentManual(
      String studentId,
      Map<String, dynamic> body,
      );
}
