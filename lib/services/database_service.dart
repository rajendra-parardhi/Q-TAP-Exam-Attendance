import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:qtap_attandance/models/AttendanceResponse.dart';
import 'package:qtap_attandance/models/Totals.dart';
import 'package:qtap_attandance/models/student_model.dart';
class ApiService {
  final String baseUrl =
      'https://api-dot-qtap-mobileapp.el.r.appspot.com/api';

  Future<AttendanceResponse> getAttendanceByHall({
    required int hallId,
    required String examDate,
    required String startTime,
    required String endTime,
  }) async {
    final uri = Uri.parse('$baseUrl/user/exam/attendance');

    final response = await http.post(
      uri,
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "hall_id": hallId,
        "exam_date": examDate,
        "start_time": startTime,
        "end_time": endTime,
      }),
    );

    if (response.statusCode == 200) {
      final jsonResponse = jsonDecode(response.body);

      if (jsonResponse['success'] == true) {
        List<Student> students = (jsonResponse['data'] as List)
            .map((e) => Student.fromJson(e))
            .toList();

        Totals totals = Totals.fromJson(jsonResponse['totals']);

        return AttendanceResponse(
          students: students,
          totals: totals,
        );
      } else {
        throw Exception("API returned success: false");
      }
    } else {
      throw Exception("Failed to fetch attendance");
    }
  }

  Future<void> updateAttendance({
    required int attendanceId,
    required String status,
    String? reason,
  }) async {
    final uri = Uri.parse('$baseUrl/user/exam/attendance/update');

    final response = await http.post(
      uri,
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "attendance_id": attendanceId,
        "status": status,
        "reason": reason ?? "",
      }),
    );

    if (response.statusCode != 200) {
      throw Exception("Failed to update attendance");
    }

    final jsonResponse = jsonDecode(response.body);

    if (jsonResponse['success'] != true) {
      throw Exception("Attendance update failed");
    }
  }
}