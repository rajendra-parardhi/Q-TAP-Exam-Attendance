
import 'package:qtap_attandance/data/api/api_service.dart';
import 'package:qtap_attandance/domain/entities/student.dart';
import 'package:qtap_attandance/domain/repositories/attandance_repository.dart';

class AttendanceRepositoryImpl implements AttendanceRepository {

  final ApiService apiService;

  AttendanceRepositoryImpl(this.apiService);

  @override
  Future<StudentAttendance> markStudentByTag(
      String tagId,
      Map<String, dynamic> body,
      ) {
    return apiService.markStudentByTag(tagId, body);
  }

  @override
  Future<StudentAttendance> markStudentManual(
      String studentId,
      Map<String, dynamic> body,
      ) {
    return apiService.markStudentManual(studentId, body);
  }
}
