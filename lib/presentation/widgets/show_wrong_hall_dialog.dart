import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/constants/app_colors.dart';
import '../bloc/attandance_bloc.dart';
import '../bloc/attandance_event.dart';
import 'attandance_listner.dart';
void showWrongHallDialog(
    BuildContext context,
    dynamic state,
    Function(ScanResult) onRestartScan,
    ) {
  showDialog(
    context: context,
    barrierDismissible: true,
    builder: (context) {
      return Dialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [

              /// 🔹 Title Row
              Row(
                children: [
                  const SizedBox(width: 24),

                  const Expanded(
                    child: Text(
                      "Wrong Hall",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: AppColors.primaryMaroon,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                      onRestartScan(ScanResult.failure);
                    },
                    child: const Icon(
                      Icons.close,
                      color: Colors.blueGrey,
                      size: 24,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              /// 🔹 Message
              Text(
                state.message,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.blueGrey,
                  fontSize: 14,
                ),
              ),

              const SizedBox(height: 20),

              /// 🔹 Details
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("HTNO: ${state.htno}"),
                  const SizedBox(height: 6),
                  Text("Actual Hall: ${state.actualHallId}"),
                  const SizedBox(height: 6),
                  Text("Current Hall: ${state.currentHallId}"),
                ],
              ),

              const SizedBox(height: 25),

              /// 🔹 Buttons
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.pop(context);
                        onRestartScan(ScanResult.failure);
                      },
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        side: const BorderSide(color: Colors.grey),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text(
                        "Cancel",
                        style: TextStyle(color: Colors.blueGrey),
                      ),
                    ),
                  ),

                  const SizedBox(width: 15),

                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);

                        context.read<AttendanceBloc>().add(
                          MarkStudentManualEvent(
                            state.htno,
                            state.body,
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryMaroon,
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text(
                        "Mark Attendance",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    },
  );
}