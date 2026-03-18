import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qtap_attandance/domain/repositories/attandance_repository.dart';
import 'package:qtap_attandance/presentation/bloc/attandance_event.dart';
import 'package:qtap_attandance/presentation/bloc/attandance_state.dart';

import '../helper/WrongHallException.dart';
import 'attendence_wrong_hall.dart';
// for WrongHallException

class AttendanceBloc extends Bloc<AttendanceEvent, AttendanceState> {
  final AttendanceRepository repository;

  AttendanceBloc(this.repository) : super(AttendanceInitial()) {

    // ===============================
    // NFC ATTENDANCE
    // ===============================
    on<MarkStudentByTagEvent>((event, emit) async {
      emit(AttendanceLoading());

      try {
        final student =
        await repository.markStudentByTag(event.tagId, event.body);

        emit(AttendanceSuccess(student));

      }on WrongHallException catch (e) {

        final updatedBody = {
          ...event.body,
          "actual_hall_id": e.actualHallId,
          "hall_id_mistach":true
        };

        emit(
          AttendanceWrongHall(
            message: e.message,
            htno: e.htno,
            actualHallId: e.actualHallId,
            currentHallId: e.currentHallId,
            body: updatedBody,
          ),
        );

      } /*on WrongHallException catch (e) {

        emit(
          AttendanceWrongHall(
            message: e.message,
            htno: e.htno,
            actualHallId: e.actualHallId,
            currentHallId: e.currentHallId,
            body: event.body,
          ),
        );

      }*/ catch (e) {
        emit(AttendanceFailure(e.toString()));
      }
    });

    // ===============================
    // MANUAL ATTENDANCE
    // ===============================
    on<MarkStudentManualEvent>((event, emit) async {
      emit(AttendanceLoading());

      try {
        final student =
        await repository.markStudentManual(event.studentId, event.body);

        emit(AttendanceSuccess(student));

      } catch (e) {
        emit(AttendanceFailure(e.toString()));
      }
    });
  }
}