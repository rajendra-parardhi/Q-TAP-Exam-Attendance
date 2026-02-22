// class Student {
//   final String id;
//   final String name;
//   final String department;
//   final int attendance_id;// we don’t get this from API yet
//   String status;
//   String attendanceMode;
//
//   Student({
//     required this.id,
//     required this.name,
//     required this.department,
//     required this.attendance_id,
//     this.status = 'Pending',
//     this.attendanceMode = 'N/A',
//   });
//
//   factory Student.fromJson(Map<String, dynamic> json) {
//     return Student(
//       id: json['student_details']?['htno'] ?? '',
//       name: json['users']?['name'] ?? '',
//       department: 'N/A',
//       attendance_id: json['attendance_id'],
//       status: json['status'] ?? 'Pending',
//       attendanceMode: json['verification_mode'] ?? 'Manual',
//     );
//   }
// }


class Student {
  final String htno;              // Hall Ticket Number
  final String name;
  final String department;
  final int attendance_id;        // Attendance record ID

  String status;
  String attendanceMode;

  Student({
    required this.htno,
    required this.name,
    required this.department,
    required this.attendance_id,
    this.status = 'Pending',
    this.attendanceMode = 'N/A',
  });

  factory Student.fromJson(Map<String, dynamic> json) {
    return Student(
      htno: json['student_details']?['htno']?.toString() ?? '',
      name: json['users']?['name'] ?? '',
      department: json['student_details']?['department'] ?? 'N/A',
      attendance_id: json['attendance_id'] ?? 0,
      status: json['status'] ?? 'Pending',
      attendanceMode: json['verification_mode'] ?? 'Manual',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "htno": htno,
      "name": name,
      "department": department,
      "attendance_id": attendance_id,
      "status": status,
      "verification_mode": attendanceMode,
    };
  }
}