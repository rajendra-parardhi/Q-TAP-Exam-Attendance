import 'package:equatable/equatable.dart';

class CourseData extends Equatable {
  final int courseId;
  final String createdAt;
  final String? department;
  final String updatedAt;
  final String courseCode;
  final String courseName;

  const CourseData({
    required this.courseId,
    required this.createdAt,
    this.department,
    required this.updatedAt,
    required this.courseCode,
    required this.courseName,
  });

  factory CourseData.fromJson(Map<String, dynamic> json) {
    return CourseData(
      courseId: json['course_id'] ?? 0,
      createdAt: json['created_at'] ?? '',
      department: json['department'],
      updatedAt: json['updated_at'] ?? '',
      courseCode: json['course_code'] ?? '',
      courseName: json['course_name'] ?? '',
    );
  }

  @override
  List<Object?> get props => [
    courseId,
    createdAt,
    department,
    updatedAt,
    courseCode,
    courseName,
  ];
}