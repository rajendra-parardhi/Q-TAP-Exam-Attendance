import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qtap_attandance/domain/entities/invigilator.dart';
import 'package:qtap_attandance/presentation/bloc/attandance_bloc.dart';
import 'package:qtap_attandance/presentation/bloc/attandance_event.dart';
import 'package:qtap_attandance/presentation/widgets/attandance_listner.dart';
import '../../core/di/injection_container.dart';
import '../../core/utils/app_logger.dart';
import '../../data/datasources/nfc_local_datasources.dart';
import '../screens/attandance_home_screen.dart';
class AttendanceHomeScreen extends StatefulWidget {
  final Invigilator invigilator;

  const AttendanceHomeScreen({
    super.key,
    required this.invigilator,
  });

  @override
  State<AttendanceHomeScreen> createState() =>
      _AttendanceHomeScreenState();
}

class _AttendanceHomeScreenState
    extends State<AttendanceHomeScreen> {

  late final NfcLocalDataSource _nfcSource;

  final GlobalKey<AttendanceHomeViewState> _homeViewKey =
  GlobalKey<AttendanceHomeViewState>();

  @override
  void initState() {
    super.initState();
    _nfcSource = sl<NfcLocalDataSource>();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _startNfc();
    });
  }

/*  Map<String, dynamic> _buildRequestBody() {
    return {
      "exam_date": widget.invigilator.date,
      "start_time": widget.invigilator.startTime,
      "end_time": widget.invigilator.endTime,
      "venue_id": widget.invigilator.venueName,
      "hall_id": widget.invigilator.hallId,
      "floor": widget.invigilator.floor,
      "invigilator_qid": widget.invigilator.invigilatorQid,
    };
  }*/

  Map<String, dynamic> _buildRequestBody() {
    return {
      "invigilator_qid": widget.invigilator.invigilatorQid,
      "exam_ids": widget.invigilator.examIds
          .map((e) => int.tryParse(e) ?? 0)
          .toList(),
    };
  }

  Future<void> _startNfc() async {
    appLog("SCAN STARTED ", "Attendance Home Screen");
    await _nfcSource.startContinuousScan(
      onTagDetected: (tagId) {
        if (!mounted) return;

        context.read<AttendanceBloc>().add(
          MarkStudentByTagEvent(
            tagId,
            _buildRequestBody(),
          ),
        );
      },
      onError: (error) {
        debugPrint("NFC Error: $error");
      },
    );
  }

  void _onManualSubmit(String studentId) {
    context.read<AttendanceBloc>().add(
      MarkStudentManualEvent(
        studentId,
        _buildRequestBody(),
      ),
    );
  }

  @override
  void dispose() {
    // _nfcSource.stopScan();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AttendanceListener(
      onRestartScan: (result) {

        if (result == ScanResult.success) {
          _homeViewKey.currentState?.refreshTotals();
        }

        _startNfc();
      },
      child: AttendanceHomeView(
        key: _homeViewKey,
        avgTime: widget.invigilator.avgTime,
        invigilator: widget.invigilator,
        onTapCard: () {},
        onManualSubmit: _onManualSubmit,
        onReturnFromReview: _startNfc,
      ),
    );
  }
}