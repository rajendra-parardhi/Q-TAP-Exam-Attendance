import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:qtap_attandance/core/constants/app_assets.dart';
import 'package:qtap_attandance/domain/entities/invigilator.dart';
import 'package:qtap_attandance/presentation/screens/attandance_home_screen.dart';
import 'package:qtap_attandance/presentation/widgets/attendance_request_logic.dart';
import 'package:qtap_attandance/presentation/widgets/student_avatar.dart';
import '../../core/constants/app_colors.dart';

class SuccessProfileCard extends StatelessWidget {
  final Invigilator invigilator;

  const SuccessProfileCard({
    super.key,
    required this.invigilator,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.grey.shade100),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.02),
                        blurRadius: 10,
                      )
                    ],
                  ),
                  child: Row(
                    children: [
                      StudentAvatar(htno: invigilator.invigilatorEid,size: 72,isStudent: false,),
                      const SizedBox(width: 15),
                      Expanded(
                        child: Column(
                          crossAxisAlignment:
                          CrossAxisAlignment.start,
                          children: [
                            Text(
                              invigilator.invigilatorName,
                              style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold),
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(
                              invigilator.invigilatorEid,
                              style: TextStyle(
                                  color: Colors.grey.shade600),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 5),
                Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.grey.shade100),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.02),
                        blurRadius: 10,
                      )
                    ],
                  ),
                  child: Column(
                    children: [
                      DetailRow(
                        Icons.meeting_room_outlined,
                        "${invigilator.hallName}-${invigilator.floor}",
                      ),
                      const Divider(thickness: 0.2),
                      DetailRow(
                        Icons.location_on_outlined,
                        invigilator.venueName,
                      ),
                      const Divider(thickness: 0.2),
                      DetailRow(
                        Icons.event_outlined,
                          DateFormat('dd-MM-yyyy').format(DateTime.parse(invigilator.date)),
                      ),
                      const Divider(thickness: 0.2),
                      DetailRow(
                        Icons.schedule_outlined,
                        "${convertUtcToIst(invigilator.startTime)} - ${convertUtcToIst(invigilator.endTime)}",
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 15),
        SizedBox(
          width: double.infinity,
          height: 55,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryMaroon,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
            ),
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      AttendanceHomeScreen(invigilator: invigilator),
                ),
              );
            },
            child: const Text(
              "START ATTENDANCE",
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.1,
              ),
            ),
          ),
        ),
      ],
    );
  }
}



String convertUtcToIst(String utcTime) {
  try {
    // Combine with date because UTC parsing needs full datetime
    DateTime utcDateTime = DateTime.parse(utcTime).toUtc();

    // Add 5 hours 30 minutes for IST
    DateTime istDateTime = utcDateTime.add(const Duration(hours: 5, minutes: 30));

    // Format to hh:mm a
    return DateFormat('hh:mm a').format(istDateTime);
  } catch (e) {
    return utcTime; // fallback
  }
}

class DetailRow extends StatelessWidget {
  final IconData icon;
  final String text;

  const DetailRow(this.icon, this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding:  EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      // decoration: BoxDecoration(
      //   color: const Color(0xFFF9F9F9),
      //   borderRadius: BorderRadius.circular(10),
      // ),
      child: Row(
        children: [
          Icon(icon, color: AppColors.primaryMaroon, size: 18),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.black87,
              ),
              softWrap: true,
              overflow: TextOverflow.visible,
            ),
          ),
        ],
      ),
    );
  }
}
