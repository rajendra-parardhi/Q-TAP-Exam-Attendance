import 'dart:async';
import 'package:flutter/material.dart';
import 'package:qtap_attandance/core/constants/app_assets.dart';
import 'package:qtap_attandance/core/constants/app_colors.dart';
import 'package:qtap_attandance/domain/entities/invigilator.dart';
import 'package:qtap_attandance/models/Totals.dart';
import 'package:qtap_attandance/presentation/screens/review_list_screen.dart';
import 'package:qtap_attandance/presentation/widgets/brand_header.dart';
import 'package:qtap_attandance/presentation/widgets/manual_entry.dart';
import 'package:qtap_attandance/services/database_service.dart';
import '../widgets/app_card_shell.dart';

class AttendanceHomeView extends StatefulWidget {
  final Invigilator invigilator;
  final VoidCallback onTapCard;
  final Function(String) onManualSubmit;
  final int avgTime;
  final VoidCallback onReturnFromReview;

  const AttendanceHomeView({
    super.key,
    required this.onTapCard,
    required this.onManualSubmit,
    required this.invigilator,
    required this.avgTime,
    required this.onReturnFromReview,
  });

  @override
  State<AttendanceHomeView> createState() => AttendanceHomeViewState();
}
 class AttendanceHomeViewState extends State<AttendanceHomeView> {

  late Duration remaining;
  Timer? _timer;
  Totals? totals;
  bool isLoadingTotals = true;

  @override
  void initState() {
    super.initState();
    _loadTotals();

    remaining =
        Duration(minutes: widget.avgTime > 0 ? widget.avgTime : 10);

    _startCountdown();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  // ===================== PUBLIC REFRESH METHOD =====================

  void refreshTotals() {
    setState(() {
      isLoadingTotals = true;
    });

    _loadTotals();
  }

  // ===================== TIMER =====================

  void _startCountdown() {
    _timer?.cancel();

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) return;

      if (remaining.inSeconds > 0) {
        setState(() {
          remaining -= const Duration(seconds: 1);
        });
      } else {
        timer.cancel();
        Navigator.pushNamedAndRemoveUntil(
            context, '/', (route) => false);
      }
    });
  }

  // ===================== LOAD TOTALS =====================

  Future<void> _loadTotals() async {
    try {
      final response = await ApiService().getAttendanceByHall(
        hallId: widget.invigilator.hallId,
        examDate: widget.invigilator.date,
        startTime: widget.invigilator.startTime,
        endTime: widget.invigilator.endTime,
      );

      if (!mounted) return;

      setState(() {
        totals = response.totals;
        isLoadingTotals = false;
      });

    } catch (e) {
      print("Load Totals Error: $e");

      if (!mounted) return;

      setState(() {
        isLoadingTotals = false;
      });
    }
  }

  // ===================== HELPERS =====================

  String formatDuration(Duration d) {
    final minutes = d.inMinutes.toString().padLeft(2, '0');
    final seconds =
    (d.inSeconds % 60).toString().padLeft(2, '0');
    return "$minutes:$seconds";
  }

  // ===================== UI =====================

  @override
  Widget build(BuildContext context) {
    return AppCardShell(
      child: Column(
        children: [
          const BrandHeader(
            padding:
            EdgeInsets.symmetric(horizontal: 5, vertical: 5),
          ),
          const SizedBox(height: 15),

          // ===== ROOM + TIMER =====

          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(
                horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: AppColors.primaryMaroon,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisAlignment:
              MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Room: ${widget.invigilator.hallName}",
                  style: const TextStyle(
                      color: Colors.white, fontSize: 15),
                ),
                Row(
                  children: [
                    const Icon(Icons.timer_outlined,
                        color: Colors.white, size: 16),
                    const SizedBox(width: 4),
                    Text(
                      formatDuration(remaining),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 15),

          // ===== MAIN BODY =====

          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [

                  // NFC UI

                  const Column(
                    children: [
                      Icon(
                        Icons.contactless_outlined,
                        size: 100,
                        color: Colors.blueAccent,
                      ),
                      SizedBox(height: 8),
                      Text(
                        "Tap Student ID Card",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryMaroon,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 3),
                      Text(
                        "Hold the card near the device",
                        style: TextStyle(
                            color: Colors.grey, fontSize: 13),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),

                  const SizedBox(height: 15),

                  // ===== TOTALS =====

                  Container(
                    padding: const EdgeInsets.symmetric(
                        vertical: 14, horizontal: 16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius:
                      BorderRadius.circular(12),
                      border: Border.all(
                          color: Colors.grey.shade200),
                    ),
                    child: Row(
                      mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "Present:",
                          style: TextStyle(
                              fontSize: 16,
                              color: Colors.blueGrey),
                        ),
                        isLoadingTotals
                            ? const SizedBox(
                          height: 18,
                          width: 18,
                          child:
                          CircularProgressIndicator(
                              strokeWidth: 2),
                        )
                            : Text(
                          "${totals?.present ?? 0} / ${totals?.total ?? 0}",
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 15),

                  // ===== BUTTONS =====

                  Row(
                    children: [
                      Expanded(
                        flex: 1,
                        child: OutlinedButton.icon(
                          onPressed: () =>
                              showManualEntryDialog(
                                  context,
                                  widget.onManualSubmit),
                          icon: const Icon(
                              Icons.vpn_key_outlined,
                              size: 16),
                          label:
                          const Text("Manual Entry"),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        flex: 1,
                        child: ElevatedButton.icon(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => ReviewListScreen(
                                  hallId: widget.invigilator.hallId,
                                  hallName: widget.invigilator.hallName,
                                  invigilator: widget.invigilator,
                                ),
                              ),
                            ).then((_) {
                              widget.onReturnFromReview(); // restart NFC
                            });
                          },
                          icon: const Icon(
                            Icons.assignment_outlined,
                            size: 16,
                            color: Colors.white,
                          ),
                          label: const Text(
                            "Review List",
                            style: TextStyle(
                                color: Colors.white),
                          ),
                          style:
                          ElevatedButton.styleFrom(
                            backgroundColor:
                            AppColors.primaryMaroon,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 15),

                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                        AppColors.primaryMaroon,
                      ),
                      onPressed: () =>
                          Navigator.pushNamedAndRemoveUntil(
                            context,
                            '/',
                                (route) => false,
                          ),
                      child: const Text(
                        "End Attendance",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight:
                          FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}