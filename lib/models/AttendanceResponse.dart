
import 'package:qtap_attandance/models/student_model.dart';

import 'Totals.dart';

class AttendanceResponse {
  final List<Student> students;
  final Totals totals;

  AttendanceResponse({
    required this.students,
    required this.totals,
  });
}
