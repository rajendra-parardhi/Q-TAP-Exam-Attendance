import 'package:equatable/equatable.dart';

import 'CourseData.dart';
import 'StudentData.dart';

class AttendanceResponse extends Equatable {
  final bool success;
  final String message;
  final StudentData studentData;
  final CourseData courseData;

  const AttendanceResponse({
    required this.success,
    required this.message,
    required this.studentData,
    required this.courseData,
  });

  factory AttendanceResponse.fromJson(Map<String, dynamic> json) {
    return AttendanceResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      studentData: StudentData.fromJson(json['student_data'] ?? {}),
      courseData: CourseData.fromJson(json['course_data'] ?? {}),
    );
  }

  @override
  List<Object> get props => [success, message, studentData, courseData];
}