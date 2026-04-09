
import 'package:qtap_attandance/data/api/api_service.dart';
import 'package:qtap_attandance/domain/entities/student.dart';
import 'package:qtap_attandance/domain/repositories/attandance_repository.dart';

import '../../domain/entities/AttendanceResponse.dart';

class AttendanceRepositoryImpl implements AttendanceRepository {

  final ApiService apiService;

  AttendanceRepositoryImpl(this.apiService);

  @override
  Future<AttendanceResponse> markStudentByTag(
      String tagId,
      Map<String, dynamic> body,
      ) {
    return apiService.markStudentByTag(tagId, body);
  }

  @override
  Future<AttendanceResponse> markStudentManual(
      String studentId,
      Map<String, dynamic> body,
      ) {
    return apiService.markStudentManual(studentId, body);
  }
}
