import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:qtap_attandance/core/constants/app_assets.dart';
import 'package:qtap_attandance/core/constants/app_colors.dart';
import 'package:qtap_attandance/domain/entities/invigilator.dart';
import 'package:qtap_attandance/models/Totals.dart';
import 'package:qtap_attandance/models/student_model.dart';
import 'package:qtap_attandance/presentation/widgets/student_avatar.dart';
import 'package:qtap_attandance/services/database_service.dart';

import '../../core/di/injection_container.dart';
import '../../core/utils/app_logger.dart';
import '../../data/datasources/nfc_local_datasources.dart';

class ReviewListScreen extends StatefulWidget {
  final int hallId;
  final String hallName;
  final Invigilator invigilator;

  const ReviewListScreen({
    super.key,
    required this.hallId,
    required this.hallName,
    required this.invigilator,
  });

  @override
  State<ReviewListScreen> createState() => _ReviewListScreenState();
}

class _ReviewListScreenState extends State<ReviewListScreen> {
  final ApiService _apiService = ApiService();

  List<Student> students = [];
  List<Student> filteredStudents = [];
  Totals? totals;

  bool isLoading = true;
  bool isUpdating = false;

  final TextEditingController _searchController = TextEditingController();
  String selectedFilter = "Total";

  @override
  void initState() {
    super.initState();
    final nfcSource = sl<NfcLocalDataSource>();
    nfcSource.stopScan();
    appLog("SCAN STOPPED ", "Review List");
    fetchAttendance();
  }
  @override
  void dispose(){
    super.dispose();

  }
  Future<void> fetchAttendance() async {
    try {


      final response = await _apiService.getAttendanceByHall(
        hallId: widget.hallId,
        examDate: widget.invigilator.date,
        startTime: widget.invigilator.startTime,
        endTime: widget.invigilator.endTime,
      );

      setState(() {
        students = response.students;
        totals = response.totals;
        filteredStudents = students;
        isLoading = false;
      });
    } catch (e) {
      print("Fetch Error: $e");
      setState(() {
        isLoading = false;
      });
    }
  }

  // ================= FILTER LOGIC =================

  void _applyFilters() {
    List<Student> tempList = students;

    // Status filter
    if (selectedFilter == "Present") {
      tempList = tempList.where((s) => s.status == "Present").toList();
    } else if (selectedFilter == "Absent") {
      tempList = tempList.where((s) => s.status == "Absent").toList();
    }

    // HTNO search filter
    if (_searchController.text.isNotEmpty) {
      tempList = tempList
          .where(
            (s) => s.htno.toLowerCase().contains(
              _searchController.text.toLowerCase(),
            ),
          )
          .toList();
    }

    setState(() {
      filteredStudents = tempList;
    });
  }

  // ================= UPDATE STATUS =================

  Future<void> _updateStudentStatus(
    Student student,
    String newStatus,
    String? reason,
  ) async {
    try {
      setState(() {
        isUpdating = true;
      });

      await _apiService.updateAttendance(
        attendanceId: student.attendance_id,
        status: newStatus,
        reason: reason,
      );

      student.status = newStatus;

      await fetchAttendance();
      _applyFilters();
    } catch (e) {
      print(e);
    } finally {
      setState(() {
        isUpdating = false;
      });
    }
  }

  // ================= SEARCH DIALOG =================

  void _showSearchDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Search by HTNO"),
        content: TextField(
          controller: _searchController,
          decoration: const InputDecoration(hintText: "Enter HTNO"),
          onChanged: (value) {
            _applyFilters();
          },
        ),
        actions: [
          TextButton(
            onPressed: () {
              _searchController.clear();
              _applyFilters();
              Navigator.pop(context);
            },
            child: const Text("Close"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: AppBar(
        backgroundColor: AppColors.primaryMaroon,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Student List Review",
          style: TextStyle(
            color: AppColors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        // actions: [
        //   IconButton(
        //     icon: const Icon(Icons.search, color: AppColors.white),
        //     onPressed: _showSearchDialog,
        //   ),
        // ],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                // ================= SUMMARY FILTER PILLS =================
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    children: [
                      _buildSummaryPill(
                        "Present: ${totals?.present ?? 0}",
                        "Present",
                        AppColors.presentGreen,
                      ),
                      const SizedBox(width: 5),
                      _buildSummaryPill(
                        "Absent: ${totals?.absent ?? 0}",
                        "Absent",
                        AppColors.redAccent,
                      ),
                      const SizedBox(width: 5),
                      _buildSummaryPill(
                        "Total: ${totals?.total ?? 0}",
                        "Total",
                        Colors.blue,
                      ),
                    ],
                  ),
                ),

                // ================= INLINE SEARCH =================
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: TextField(
                    controller: _searchController,
                    onChanged: (value) {
                      _applyFilters();
                    },
                    decoration: InputDecoration(
                      hintText: "Search by HTNO",
                      prefixIcon: const Icon(Icons.search),
                      suffixIcon: _searchController.text.isNotEmpty
                          ? IconButton(
                              icon: const Icon(Icons.close),
                              onPressed: () {
                                _searchController.clear();
                                _applyFilters();
                              },
                            )
                          : null,
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: const EdgeInsets.symmetric(vertical: 0),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                // ================= STUDENT LIST =================
                Expanded(
                  child: filteredStudents.isEmpty
                      ? const Center(
                          child: Text(
                            "No students found",
                            style: TextStyle(fontSize: 16),
                          ),
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          itemCount: filteredStudents.length,
                          itemBuilder: (context, index) {
                            return _buildStudentCard(filteredStudents[index]);
                          },
                        ),
                ),
              ],
            ),
    );
  }

  Widget _buildSummaryPill(String text, String filterKey, Color color) {
    bool isSelected = selectedFilter == filterKey;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedFilter = filterKey;
          });
          _applyFilters();
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isSelected ? color : color.withOpacity(0.5),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Center(
            child: Text(
              text,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 13,
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ================= STUDENT CARD =================

  Widget _buildStudentCard(Student student) {
    bool isPresent = student.status == "Present";

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: IntrinsicHeight(
        child: Row(
          children: [
            Container(
              width: 8,
              decoration: BoxDecoration(
                color: isPresent ? AppColors.presentGreen : Colors.redAccent,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(15),
                  bottomLeft: Radius.circular(15),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child:StudentAvatar(htno: student.htno,size: 36,isStudent: true,),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    student.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  Text(
                    "HTNO: ${student.htno}",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.grey,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: GestureDetector(
                onTap: () {
                  _showReasonDialog(student);
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: isPresent
                        ? AppColors.presentGreen
                        : AppColors.absentYellow,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      Text(
                        student.status,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Icon(Icons.arrow_drop_down, color: Colors.white),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================= REASON DIALOG =================

  void _showReasonDialog(Student student) {
    final TextEditingController controller = TextEditingController();
    final formKey = GlobalKey<FormState>();
    var newStatus = student.status == "Absent" ? "Present" : "Absent";

    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "Enter Reason for marking ${student.name} as $newStatus:",
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 15),
                TextFormField(
                  maxLines: 1,
                  controller: controller,
                  decoration: InputDecoration(
                    prefixIcon: const Icon(
                      Icons.badge_outlined,
                      color: Colors.blueGrey,
                    ),
                    hintText: "Enter Reason",
                    filled: true,
                    fillColor: const Color(0xFFF9F9F9),
                    contentPadding: const EdgeInsets.symmetric(vertical: 15),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: Colors.grey,
                        width: 0.5,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: AppColors.primaryMaroon,
                      ),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Please enter Reason";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.redAccent,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        onPressed: () => Navigator.pop(context),
                        child: const Text(
                          "Cancel",
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.presentGreen,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        onPressed: () {
                          if (formKey.currentState!.validate()) {
                            Navigator.pop(context);
                            _updateStudentStatus(
                              student,
                              newStatus,
                              controller.text.trim(),
                            );
                          }
                        },
                        child: const Text(
                          "Confirm",
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
