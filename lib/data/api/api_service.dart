//
// import 'dart:convert';
// import 'package:flutter_dotenv/flutter_dotenv.dart';
// import 'package:http/http.dart' as http;
//
// class ApiService {
//
//   final String baseUrl = dotenv.env['BASE_URL'] ?? '';
//
//
//   Future<Map<String, dynamic>> getInvigilator(String tagId) async {
//     final uri = Uri.parse('$baseUrl/user/invigilator/$tagId');
//
//     final response = await http.get(uri);
//
//     print("Status Code: ${response.statusCode}");
//     print("Response Body: ${response.body}");
//
//     final jsonResponse = jsonDecode(response.body);
//
//     if (response.statusCode == 200) {
//       List<dynamic> list = jsonResponse['invigilatorInfo'];
//
//       if (list.isNotEmpty) {
//         return list[0]; // 🔥 return first object
//       } else {
//         throw Exception("No invigilator data found");
//       }
//     } else {
//       throw Exception(jsonResponse['error'] ?? "Authentication Failed");
//     }
//   }
// //   if (response.statusCode == 200) {
// //     return jsonResponse['invigilatorInfo'] ?? [];
// //   } else {
// //     throw Exception(jsonResponse['error'] ?? "Authentication Failed");
// //   }
// // }
// }

import 'dart:convert';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;
import 'package:qtap_attandance/domain/entities/student.dart';

import '../../domain/entities/AttendanceResponse.dart';
import '../../presentation/helper/WrongHallException.dart';

class ApiService {
  final String baseUrl = dotenv.env['BASE_URL'] ?? '';

  // ===============================
  // 🔹 INVIGILATOR API
  // ===============================
  Future<Map<String, dynamic>> getInvigilator(String tagId) async {
    final uri = Uri.parse('$baseUrl/user/invigilator/$tagId');

    final response = await http.get(uri);

    print("Status Code: ${response.statusCode}");
    print("Response Body: ${response.body}");

    final jsonResponse = jsonDecode(response.body);

    if (response.statusCode == 200) {
      List<dynamic> list = jsonResponse['invigilatorInfo'];

      if (list.isNotEmpty) {
        return list[0];
      } else {
        throw Exception("No invigilator data found");
      }
    } else {
      throw Exception(jsonResponse['error'] ?? "Authentication Failed");
    }
  }

  // ===============================
  // 🔹 STUDENT ATTENDANCE (TAG)
  // ===============================
  Future<StudentAttendance> markStudentByTagOld(
    String tagId,
    Map<String, dynamic> body,
  ) async {
    final response = await http.post(
      Uri.parse("$baseUrl/user/student/$tagId"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(body),
    );

    final data = jsonDecode(response.body);

    if (response.statusCode == 200 && data["success"] == true) {
      return StudentAttendance(
        name: data["student_data"]["name"],
        htno: data["student_data"]["htno"],
        status: data["student_data"]["status"],
        verificationMode: data["student_data"]["verification_mode"],
        courseName: data["course_data"]["course_name"],
      );
    } else if (data["actual_hall_id"] != null && data["htno"] != null) {
      throw WrongHallException(
        message: data["error"],
        actualHallId: data["actual_hall_id"],
        currentHallId: data["hall_id"],
        htno: data["htno"],
      );
    } else {
      throw Exception(data["error"] ?? "Attendance failed");
    }
  }

  Future<AttendanceResponse> markStudentByTag(
      String tagId,
      Map<String, dynamic> body,
      ) async {
    final response = await http.post(
      Uri.parse("$baseUrl/attendance/v2/student/$tagId"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(body),
    );

    final data = jsonDecode(response.body);

    if (response.statusCode == 200 && data["success"] == true) {
      final attendanceResponse = AttendanceResponse.fromJson(data);
      return attendanceResponse;
     /* return StudentAttendance(
        name: data["student_data"]["name"],
        htno: data["student_data"]["htno"],
        status: data["student_data"]["status"],
        verificationMode: data["student_data"]["verification_mode"],
        courseName: data["course_data"]["course_name"],
      );*/
    } else if (data["actual_hall_id"] != null && data["htno"] != null) {
      throw WrongHallException(
        message: data["error"],
        actualHallId: data["actual_hall_id"],
        currentHallId: data["hall_id"],
        htno: data["htno"],
      );
    } else {
      throw Exception(data["error"] ?? "Attendance failed");
    }
  }

  // ===============================
  // 🔹 STUDENT ATTENDANCE (MANUAL)
  // ===============================
  Future<StudentAttendance> markStudentManualOld(
    String studentId,
    Map<String, dynamic> body,
  ) async {
    final response = await http.post(
      Uri.parse("$baseUrl/user/student/manual/attendance"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"htno": studentId, ...body}),
    );

    final data = jsonDecode(response.body);

    if (response.statusCode == 200 && data["success"] == true) {
      return StudentAttendance(
        name: data["student_data"]["name"],
        htno: data["student_data"]["htno"],
        status: data["student_data"]["status"],
        verificationMode: "Manual",
        courseName: data["course_data"]["course_name"],
      );
    } else {
      throw Exception(data["message"] ?? "Manual attendance failed");
    }
  }

  Future<AttendanceResponse> markStudentManual(
      String studentId,
      Map<String, dynamic> body,
      ) async {
    final response = await http.post(
      Uri.parse("$baseUrl/attendance/v2/student/manual/attendance"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"htno": studentId, ...body}),
    );

    final data = jsonDecode(response.body);

    if (response.statusCode == 200 && data["success"] == true) {
      final attendanceResponse = AttendanceResponse.fromJson(data);
      return attendanceResponse;
    } else {
      throw Exception(data["message"] ?? "Manual attendance failed");
    }
  }
}
