import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qtap_attandance/presentation/bloc/attandance_bloc.dart';
import 'package:qtap_attandance/presentation/bloc/attandance_state.dart';
import 'package:qtap_attandance/presentation/screens/attendance_success_screen.dart';
import 'package:qtap_attandance/presentation/screens/invalid_card_screen.dart';
import 'package:qtap_attandance/presentation/widgets/show_wrong_hall_dialog.dart';

import '../bloc/attandance_event.dart';
import '../bloc/attendence_wrong_hall.dart';

enum ScanResult {
  success,
  failure,
}

class AttendanceListener extends StatelessWidget {
  final Widget child;
  final void Function(ScanResult result) onRestartScan;

  const AttendanceListener({
    super.key,
    required this.child,
    required this.onRestartScan,
  });

  @override
  Widget build(BuildContext context) {
    return BlocListener<AttendanceBloc, AttendanceState>(
      listener: (context, state) {
        if (state is AttendanceLoading) {
          showDialog(
            context: context,
            barrierDismissible: false,
            builder: (_) =>
            const Center(child: CircularProgressIndicator()),
          );
        }

        else if (state is AttendanceSuccess) {
          if (Navigator.of(context, rootNavigator: true).canPop()) {
            Navigator.of(context, rootNavigator: true).pop();
          }

          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!context.mounted) return;

            Navigator.of(context, rootNavigator: true)
                .push(
              MaterialPageRoute(
                builder: (_) =>
                    AttendanceSuccessScreen(student: state.student),
              ),
            )
                .then((_) {
              onRestartScan(ScanResult.success);
            });
          });
        }

        else if (state is AttendanceFailure) {
          if (Navigator.of(context, rootNavigator: true).canPop()) {
            Navigator.of(context, rootNavigator: true).pop();
          }

          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!context.mounted) return;

            Navigator.of(context, rootNavigator: true)
                .push(
              MaterialPageRoute(
                builder: (_) => InvalidCardScreen(),
              ),
            )
                .then((_) {
              onRestartScan(ScanResult.failure);
            });
          });
        }else if (state is AttendanceWrongHall) {

          if (Navigator.of(context, rootNavigator: true).canPop()) {
            Navigator.of(context, rootNavigator: true).pop();
          }
          showWrongHallDialog(
            context,
            state,
            onRestartScan,
          );

          // showDialog(
          //   context: context,
          //   builder: (_) {
          //     return AlertDialog(
          //       title: const Text("Wrong Hall"),
          //       content: Text(
          //         "${state.message}\n\n"
          //             "HTNO: ${state.htno}\n"
          //             "Actual Hall: ${state.actualHallId}\n"
          //             "Current Hall: ${state.currentHallId}",
          //       ),
          //       actions: [
          //
          //         TextButton(
          //           onPressed: () {
          //             Navigator.pop(context);
          //             onRestartScan(ScanResult.failure);
          //           },
          //           child: const Text("Cancel"),
          //         ),
          //
          //         ElevatedButton(
          //           onPressed: () {
          //
          //             Navigator.pop(context);
          //
          //             context.read<AttendanceBloc>().add(
          //               MarkStudentManualEvent(
          //                 state.htno,
          //                 state.body
          //                 // same body used earlier
          //               )
          //             );
          //           },
          //           child: const Text("Mark Attendance"),
          //         ),
          //       ],
          //     );
          //   },
          // );
        }
      },
      child: child,
    );
  }
}